From: "binarycode" <binarycode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman rootless startup: missing dependency in systemd PATH
Date: Wed, 20 Oct 2021 09:55:44 +0000
Message-ID: <138423.c947512138@nixpkgs.nixlore.dev>
In-Reply-To: <138423@nixpkgs.nixlore.dev>
References: <138423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138423#issuecomment-947512138
X-GitHub-Login: binarycode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same issue with rootless podman containers launched by systemd. Following configuration snippet could be used for a simple repro:

```nix
{ pkgs, ... }: let
  user = "test";
  group = "test";
  container = "rootless-podman-test";
  service = {
    serviceConfig = {
      User = user;
      Group = group;
      Type = "oneshot";
    };
    script = "${pkgs.podman}/bin/podman run --name ${container} --replace --rm docker.io/library/hello-world:latest";
    preStop = "${pkgs.podman}/bin/podman stop ${container}";
  };
in {
  systemd.services = {
    rootless-podman-test1 = service;
    rootless-podman-test2 = service // {
      path = [ pkgs.shadow ];
    };
  };
  users = {
    groups.${group} = {};
    users.${user} = {
      isNormalUser = true;
      group = group;
    };
  };
}
```

```
# loginctl enable-linger test

# systemctl start rootless-podman-test1
Job for rootless-podman-test1.service failed because the control process exited with error code.
See "systemctl status rootless-podman-test1.service" and "journalctl -xeu rootless-podman-test1.service" for details.

# journalctl -u rootless-podman-test1
Oct 20 12:26:55 oat systemd[1]: Starting rootless-podman-test1.service...
Oct 20 12:26:55 oat rootless-podman-test1-start[2539262]: Error: command required for rootless mode with multiple IDs: exec: "newuidmap": executable file not found in $PATH
Oct 20 12:26:55 oat systemd[1]: rootless-podman-test1.service: Main process exited, code=exited, status=125/n/a
Oct 20 12:26:55 oat systemd[1]: rootless-podman-test1.service: Failed with result 'exit-code'.
Oct 20 12:26:55 oat systemd[1]: Failed to start rootless-podman-test1.service.

# systemctl start rootless-podman-test2
Job for rootless-podman-test2.service failed because the control process exited with error code.
See "systemctl status rootless-podman-test2.service" and "journalctl -xeu rootless-podman-test2.service" for details.

# journalctl -u rootless-podman-test2
Oct 20 12:28:02 oat systemd[1]: Starting rootless-podman-test2.service...
Oct 20 12:28:02 oat rootless-podman-test2-start[2541461]: Error: cannot setup namespace using newuidmap: exit status 1
Oct 20 12:28:02 oat systemd[1]: rootless-podman-test2.service: Main process exited, code=exited, status=125/n/a
Oct 20 12:28:02 oat systemd[1]: rootless-podman-test2.service: Failed with result 'exit-code'.
Oct 20 12:28:02 oat systemd[1]: Failed to start rootless-podman-test2.service.
```

So if the `shadow` package is not in path of the service, the service fails with `"newuidmap": executable file not found in $PATH` error, but if I add it to the path manually, it fails with `cannot setup namespace using newuidmap: exit status 1` error.

If I try to launch same container manually, it works fine:
```
# su test -c 'podman run --rm docker.io/library/hello-world:latest'
Trying to pull docker.io/library/hello-world:latest...
Getting image source signatures
Copying blob 2db29710123e done
Copying config feb5d9fea6 done
Writing manifest to image destination
Storing signatures

Hello from Docker!
This message shows that your installation appears to be working correctly.

To generate this message, Docker took the following steps:
 1. The Docker client contacted the Docker daemon.
 2. The Docker daemon pulled the "hello-world" image from the Docker Hub.
    (amd64)
 3. The Docker daemon created a new container from that image which runs the
    executable that produces the output you are currently reading.
 4. The Docker daemon streamed that output to the Docker client, which sent it
    to your terminal.

To try something more ambitious, you can run an Ubuntu container with:
 $ docker run -it ubuntu bash

Share images, automate workflows, and more with a free Docker ID:
 https://hub.docker.com/

For more examples and ideas, visit:
 https://docs.docker.com/get-started/
```

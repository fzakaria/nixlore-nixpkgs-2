From: "binarycode" <binarycode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman rootless startup: missing dependency in systemd PATH
Date: Wed, 20 Oct 2021 17:34:43 +0000
Message-ID: <138423.c947888673@nixpkgs.nixlore.dev>
In-Reply-To: <138423@nixpkgs.nixlore.dev>
References: <138423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138423#issuecomment-947888673
X-GitHub-Login: binarycode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, looks like the issue was that the `newuidmap` binary from `shadow` package lacks suid bit, and a wrapper located in `/run/wrappers/bin/newuidmap` should be used instead.

I'm able to successfully run rootless containers using following configuration:
```nix
{ pkgs, ... }: let
  user = "test";
  group = "test";
  container = "rootless-podman-test";
in {
  systemd.services.rootless-podman-test = {
    path = [ "/run/wrappers" ];
    serviceConfig = {
      User = user;
      Group = group;
      Type = "oneshot";
    };
    script = "${pkgs.podman}/bin/podman run --name ${container} --replace --rm docker.io/library/hello-world:latest";
    preStop = "${pkgs.podman}/bin/podman stop ${container}";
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

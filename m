From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia support in both docker and podman seems to be broken
Date: Mon, 06 Sep 2021 18:09:12 +0000
Message-ID: <136920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136920
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the following in my configuration.nix:

```
let linux = pkgs.linuxPackages_5_13;
...
  boot.kernelPackages = linux;
  boot.extraModulePackages = [ config.boot.kernelPackages.nvidia_x11 ];

  hardware.opengl = {
    setLdLibraryPath = true;
    enable = true;
    driSupport = true;
    driSupport32Bit = true;
  };

  virtualisation.docker = {
    enable = true;
    enableNvidia = true;
  };

  virtualisation.podman = {
    enable = true;
    enableNvidia = true;
  };

  environment.systemPackages = with pkgs; [
    nvidia-docker
    nvidia-podman
    linux.nvidia_x11
};
```

```
➜  ~ docker run -ti --gpus=all --rm nvidia/cuda:11.4.1-devel-centos8
docker: Error response from daemon: failed to create shim: OCI runtime create failed: container_linux.go:380: starting container process caused: process_linux.go:545: container init caused: Running hook #0:: error running hook: exit status 1, stdout: , stderr: nvidia-container-cli: initialization error: driver error: failed to process request: unknown.
```

Corresponding logs:

```
Sep 06 18:48:54 pavel-nix dockerd[2367]: time="2021-09-06T18:48:54.439942104+01:00" level=info msg="starting signal loop" namespace=moby path=/run/docker/containerd/daemon/io.containerd.runtime.v2.task/moby/4c03cf11dd9c004a4817ff412cd14255a31695dc402084328faa4b1d5f4df7dc pid=9233
Sep 06 18:48:54 pavel-nix systemd[1]: Started libcontainer container 4c03cf11dd9c004a4817ff412cd14255a31695dc402084328faa4b1d5f4df7dc.
Sep 06 18:48:54 pavel-nix systemd[1]: docker-4c03cf11dd9c004a4817ff412cd14255a31695dc402084328faa4b1d5f4df7dc.scope: Succeeded.
Sep 06 18:48:54 pavel-nix systemd[1]: Stopped libcontainer container 4c03cf11dd9c004a4817ff412cd14255a31695dc402084328faa4b1d5f4df7dc.
Sep 06 18:48:54 pavel-nix dockerd[2367]: time="2021-09-06T18:48:54.494766918+01:00" level=info msg="shim disconnected" id=4c03cf11dd9c004a4817ff412cd14255a31695dc402084328faa4b1d5f4df7dc
Sep 06 18:48:54 pavel-nix dockerd[2367]: time="2021-09-06T18:48:54.494802486+01:00" level=warning msg="cleaning up after shim disconnected" id=4c03cf11dd9c004a4817ff412cd14255a31695dc402084328faa4b1d5f4df7dc namespace=moby
Sep 06 18:48:54 pavel-nix dockerd[2367]: time="2021-09-06T18:48:54.494809971+01:00" level=info msg="cleaning up dead shim"
Sep 06 18:48:54 pavel-nix dockerd[2367]: time="2021-09-06T18:48:54.514158189+01:00" level=warning msg="cleanup warnings time=\"2021-09-06T18:48:54+01:00\" level=info msg=\"starting signal loop\" namespace=moby pid=9268\n"
Sep 06 18:48:54 pavel-nix dockerd[2367]: time="2021-09-06T18:48:54.514360350+01:00" level=error msg="copy shim log" error="read /proc/self/fd/13: file already closed"
Sep 06 18:48:54 pavel-nix dockerd[2254]: time="2021-09-06T18:48:54.514607027+01:00" level=error msg="stream copy error: reading from a closed fifo"
Sep 06 18:48:54 pavel-nix kernel: docker0: port 1(veth4091f03) entered disabled state
Sep 06 18:48:54 pavel-nix dockerd[2254]: time="2021-09-06T18:48:54.514614101+01:00" level=error msg="stream copy error: reading from a closed fifo"
Sep 06 18:48:54 pavel-nix kernel: device veth4091f03 left promiscuous mode
Sep 06 18:48:54 pavel-nix kernel: docker0: port 1(veth4091f03) entered disabled state
Sep 06 18:48:54 pavel-nix dockerd[2254]: time="2021-09-06T18:48:54.562242760+01:00" level=error msg="4c03cf11dd9c004a4817ff412cd14255a31695dc402084328faa4b1d5f4df7dc cleanup: failed to delete container from containerd: no such container"
Sep 06 18:48:54 pavel-nix dockerd[2254]: time="2021-09-06T18:48:54.608325609+01:00" level=error msg="Handler for POST /v1.41/containers/4c03cf11dd9c004a4817ff412cd14255a31695dc402084328faa4b1d5f4df7dc/start returned error: failed to create shim: OCI runtime create failed: container_linux.go:380: starting container process caused: process_linux.go:545: container init caused: Running hook #0:: error running hook: exit status 1, stdout: , stderr: nvidia-container-cli: initialization error: driver error: failed to process request: unknown"
```

Also there is nothing in dmesg.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
/nix/store/p5lnl4zr45n7mf9kz9w8yz3rqh001b5c-bash-interactive-4.4-p23-dev
copying path '/nix/store/p5lnl4zr45n7mf9kz9w8yz3rqh001b5c-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
- system: `"x86_64-linux"`
- host os: `Linux 5.13.14, NixOS, 21.05.2981.1e5c35dfbc8 (Okapi)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.3.15`
- channels(root): `"nixos-21.05.2981.1e5c35dfbc8"`
- channels(pavel): `""`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136920

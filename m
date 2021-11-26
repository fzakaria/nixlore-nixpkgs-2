From: "x80486" <x80486@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package docker-compose not working anymore under Linux
Date: Fri, 26 Nov 2021 03:08:25 +0000
Message-ID: <147450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147450
X-GitHub-Login: x80486
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the Bug

I used to have `docker-compose` installed with Nix. I can't tell when this stopped working, but since I use it quite frequently it shouldn't be more than a week or so. The package is installed, but the `docker-compose` command is not recognized anymore.

### Steps To Reproduce

1. Install Arch Linux
2. Upgrade `docker` to version `20.10.11`
3. Install `docker-compose` via Nix (`nix-env --install --prebuilt-only docker-compose`)
4. Good luck trying to execute `docker-compose` 🤪 

### Expected behavior

`docker-compose` command should be available in the `PATH` — I've sourced the shell, closed the `Terminal` application, restarted the system, etc.

### Additional context

Since Arch Linux is a rolling release, I'm not sure if the current `docker` version that might be interfering somehow with `docker-compose`.

```shell
$ nix-env --query | grep docker 
docker-compose-2.0.1
$ docker-
docker-init         docker-proxy        docker-slim         docker-slim-sensor
```

### Metadata

```shell
$ nix-shell -p nix-info --run "nix-info -m" 
these 21 paths will be fetched (48.73 MiB download, 222.85 MiB unpacked):
  /nix/store/1pd6qkib7k0lzjpj6njw34yiwnahmqx6-diffutils-3.8
  /nix/store/220vwl17jy619jfrmifarw09sgfdkvr9-gnused-4.8
 ...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81-1-lts, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(gorre): `"nixpkgs-21.11pre333180.98747f27ecf"`
 - nixpkgs: `/home/x80486/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147450

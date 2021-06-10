From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builds.sr.ht doesn't work
Date: Thu, 10 Jun 2021 12:30:12 +0000
Message-ID: <126111.c858579414@nixpkgs.nixlore.dev>
In-Reply-To: <126111@nixpkgs.nixlore.dev>
References: <126111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126111#issuecomment-858579414
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the original issue was because of the buildsrht/buildssrht confusion in `srht-update-profiles`, but [Drew is saying](https://lists.sr.ht/~sircmpwn/sr.ht-discuss/%3C20210609155741.pajmqdu5qcezbsmt%40tsurf%3E) it's a one-off problem that may not be needed anymore. This patch allows the preStart to proceed even if that script fails. If this works and we see that the whole thing is not needed we can remove that part of the script.
>
> [tomberek@20cab8a](https://github.com/tomberek/nixpkgs/commit/20cab8aad8871b8cf1e1a9e46110a569925b6e35)
>
> @misuzu: does this work for you?

I've removed the state before trying your changes.

It seems to load without 500s now, but I see the following error in logs:
```
Jun 10 15:20:46 localhost buildsrht-pre-start[2043385]: INFO  [alembic.runtime.migration] Context impl PostgresqlImpl.
Jun 10 15:20:46 localhost buildsrht-pre-start[2043385]: INFO  [alembic.runtime.migration] Will assume transactional DDL.
Jun 10 15:20:46 localhost buildsrht-pre-start[2043385]: INFO  [alembic.runtime.migration] Context impl PostgresqlImpl.
Jun 10 15:20:46 localhost buildsrht-pre-start[2043385]: INFO  [alembic.runtime.migration] Will assume transactional DDL.
Jun 10 15:20:46 localhost buildsrht-pre-start[2043464]: Traceback (most recent call last):
Jun 10 15:20:46 localhost buildsrht-pre-start[2043464]:   File "/nix/store/8yiy7xj35nyqdb341qb1p0ppc8yrv8yf-python3.8-srht-0.67.4/bin/.srht-update-profiles-wrapped", line 7, in <module>
Jun 10 15:20:46 localhost buildsrht-pre-start[2043464]:     app = __import__(site.replace(".", "") + ".app").app.app # disgusting hack
Jun 10 15:20:46 localhost buildsrht-pre-start[2043464]: ModuleNotFoundError: No module named 'buildssrht'
Jun 10 15:20:46 localhost systemd[1]: Started builds.sr.ht website service.
```
I've also tried submitting the following task:
```yaml
image: archlinux
packages:
  - meson
  - scdoc
  - wayland-protocols
  - wlroots-git
  - wayland
  - libxkbcommon
  - cairo
  - pango
  - gdk-pixbuf2
  - pixman
  - libinput
  - xorg-server-xwayland
sources:
  - https://github.com/swaywm/sway
tasks:
  - setup: |
      cd sway
      meson build
  - build: |
      cd sway
      ninja -C build
```
But it fails with a weird error:
```
[#2] 2021/06/10 15:26:33 Booting image archlinux (default) on port 22101
Unknown image archlinux
[#2] 2021/06/10 15:26:33 Error: boot: exit status 1
```
<del>And it's not exactly clear from the documentation where it is searching for images.</del>
I guess the `services.sourcehut.builds.images` option should be required.

I've tried using a simplified example:
```
images = {
  nixos.unstable.x86_64 = (import ("${pkgs.sourcehut.buildsrht}/lib/images/nixos/image.nix") {
    pkgs = pkgs;
  });
};
```
But it fails to evaluate when used with flakes:
```
error: access to path '/nix/store/81k4j2mfyb1vnj9h1byb7z4akw04yfg5-5n9kp5n61fgyrk9gglxci30dv8c2rm2c-source/nixos/lib/eval-config.nix' is forbidden in restricted mode
(use '--show-trace' to show detailed location information)
```
Is there a workaround for this issue (other than `--impure`)?

I've also found that descriptions for `enableWorker` is wrong:
`cd ${scfg.statePath}/images; docker build -t qemu -f qemu/Dockerfile .`
should be
`cd ${pkgs.sourcehut.buildsrht}/lib/images; docker build -t qemu -f qemu/Dockerfile .`
Sadly, it's still unusable as is - `nix-shell` command would be more helpful.

Building `qemu` image using `nix` and importing it into docker on start would be even better. This worked for me:
```nix
{ config, pkgs, ... }:

{
  systemd.services.builds-docker-qemu = {
    after = [ "network.target" ];
    wantedBy = [ "multi-user.target" ];
    path = with pkgs; [ docker ];
    script = ''
      ${pkgs.dockerTools.streamLayeredImage {
        name = "qemu";
        tag = "latest";
        contents = with pkgs; [ qemu_kvm ];
      }} | docker load
    '';
    serviceConfig = {
      Type = "oneshot";
    };
  };
}
```

From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/no-x-libs: add qtbase
Date: Tue, 24 Jan 2023 20:47:43 +0000
Message-ID: <212460.c1402631721@nixpkgs.nixlore.dev>
In-Reply-To: <212460@nixpkgs.nixlore.dev>
References: <212460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212460#issuecomment-1402631721
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps to reproduce error:
1. Apply patch:
```diff
diff --git a/nixos/tests/mumble.nix b/nixos/tests/mumble.nix
index 2b5cc20163b..4fa16fce403 100644
--- a/nixos/tests/mumble.nix
+++ b/nixos/tests/mumble.nix
@@ -20,6 +20,7 @@ in

   nodes = {
     server = { config, ... }: {
+      environment.noXlibs = true;
       services.murmur.enable = true;
       services.murmur.registerName = "NixOS tests";
       services.murmur.password = "$MURMURD_PASSWORD";

```

2. Run test:
```
nix-build nixos/tests/mumble.nix
these 32 derivations will be built:
  /nix/store/i0fsnhhp8rjnkvyii7qm41dyvdr1jcrn-udev-rules.drv
  /nix/store/1cy9yjca8qkr6zpbbw79f38k0sklq97j-unit-systemd-udevd.service.drv
...
Checking that all programs called by relative paths in udev rules exist in /nix/store/cgjjaqvxpq1z1a9bnxjvszjzvm93razf-systemd-252.4/lib/udev... OK
Checking that all programs called by absolute paths in udev rules exist... OK
building '/nix/store/v3304g78g6fp84jkbjrsg4mh4fdq89mn-install-grub.sh.drv'...
building '/nix/store/x9da0c5ih8kgm2v30skk6dm80lbxncqv-system-path.drv'...
unpacking sources
unpacking source archive /nix/store/8y80gh4xdp58b17f934km8rafh7asp7m-gtk+-3.24.35.tar.xz

building '/nix/store/qp591ynfgppa1lld1jkxzq3h5f5v4ad0-unit-nix-daemon.service.drv'...
created 6103 symlinks in user environment
...
Run-time dependency iso-codes found: YES 4.11.0
Run-time dependency tracker-sparql-3.0 found: YES 3.4.2
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency cairo-xlib found: NO (tried pkgconfig)

meson.build:526:97: ERROR: Dependency "cairo-xlib" not found, tried pkgconfig

A full log can be found at /build/gtk+-3.24.35/build/meson-logs/meson-log.txt
error: builder for '/nix/store/qaf7ca2p2lglw6pjc02kj0zvr40z1l6f-gtk+3-3.24.35.drv' failed with exit code 1;
```

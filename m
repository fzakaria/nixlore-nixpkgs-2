From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bee: make it able to start n instances
Date: Sat, 12 Jun 2021 21:12:39 +0000
Message-ID: <113940.rc650436946@nixpkgs.nixlore.dev>
In-Reply-To: <113940.rc650425078@nixpkgs.nixlore.dev>
References: <113940@nixpkgs.nixlore.dev> <113940.rc650425078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113940#discussion_r650436946
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/go-ethereum.nix b/pkgs/applications/blockchains/go-ethereum.nix
> @@ -1,9 +1,10 @@
> -{ lib, stdenv, buildGoModule, fetchFromGitHub, libobjc, IOKit }:
> +{ lib, stdenv, buildGoModule, fetchFromGitHub, libobjc ? null, IOKit ? null }:

@SuperSandro2000

i don't know what "inherit the packages correctly" means. this is what i use locally to invoke/test the build (this works):
```
nix-build --pure -E "with import <nixpkgs> {}; callPackage /[...]nixpkgs/pkgs/applications/networking/bee/bee.nix {}"
```
but when i use with `nixos-rebuild`, it doesn't work. this is my config (it's `import`ed into `configuration.nix`):
```
{ config, pkgs, ... }:

let
  baseconfig = { allowUnfree = true; };
  masterBasePath = "/home/alendvai/workspace/nixos/nixpkgs";
  beeFromCheckout = true;
  unstableTarball = if beeFromCheckout then null else fetchTarball https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz;
  latest =
    if beeFromCheckout then
      import masterBasePath { config = baseconfig; }
    else
      import unstableTarball { config = baseconfig; };
  beePortBase = 4500;
in
{
  imports =
    if beeFromCheckout then
      [
        "${masterBasePath}/nixos/modules/services/networking/bee/bee.nix"
        "${masterBasePath}/nixos/modules/services/networking/bee/bee-clef.nix"
      ]
    else
      [
        (unstableTarball + "/nixos/modules/services/networking/bee.nix")
        (unstableTarball + "/nixos/modules/services/networking/bee-clef.nix")
      ];

  # disable the ones coming from stable
  disabledModules = [
    "services/networking/bee.nix"
    "services/networking/bee-clef.nix"
  ];

  nixpkgs.overlays = [
    (self: super:
      if beeFromCheckout then {
        go-ethereum       = (latest.callPackage "${masterBasePath}/pkgs/applications/blockchains/go-ethereum.nix" { });
        bee               = (latest.callPackage "${masterBasePath}/pkgs/applications/networking/bee/bee.nix" { });
        bee-unstable      = (latest.callPackage "${masterBasePath}/pkgs/applications/networking/bee/bee.nix" { version = "unstable"; });
        bee-clef          = (latest.callPackage "${masterBasePath}/pkgs/applications/networking/bee/bee-clef.nix" { });
        bee-clef-unstable = (latest.callPackage "${masterBasePath}/pkgs/applications/networking/bee/bee-clef.nix" {  version = "unstable"; });
      }
      else {
        go-ethereum       = latest.go-ethereum;
        bee               = latest.bee;
        bee-unstable      = latest.bee-unstable;
        bee-clef          = latest.bee-clef;
      }
    )
  ];

  services.bee = {
    instanceCount = 2;
    #package = pkgs.bee;
    #package = pkgs.bee-unstable;
    p2pPortBase = beePortBase;
    daemonNiceLevel = 19;
    daemonIOSchedulingClass = "idle";

    settings = {
      full-node = true;
      debug-api-enable = true;
      global-pinning-enable = true;
      db-open-files-limit = 8000;
      db-block-cache-capacity = 134217728;
      db-write-buffer-size = 134217728;
    };
  };

  services.bee-clef = {
    daemonNiceLevel = 19;
    daemonIOSchedulingClass = "idle";
  };

[...]
```
the error:
```
# nixos-rebuild switch --show-trace
building Nix...
building the system configuration...
error: while evaluating the attribute 'activationScript' of the derivation 'nixos-system-serlap-21.05.906.cedcf2565c6' at /nix/store/bzp8hl2skgaj8qir935vprny6p0xiq0k-nixos-21.05.906.cedcf2565c6/nixos/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating the attribute 'system.activationScripts.script' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:80:9:
while evaluating 'textClosureMap' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings-with-deps.nix:75:35, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:101:18:
while evaluating 'id' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/trivial.nix:14:5, called from undefined position:
while evaluating the attribute 'text' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:9:5:
while evaluating the attribute 'text' at undefined position:
while evaluating 'g' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:298:19, called from undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:140:72, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:301:20:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:525:9:
while evaluating the option `system.activationScripts.etc.text':
while evaluating the attribute 'mergedValue' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:557:5:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:551:9:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:650:7:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:537:28, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:537:17:
while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix':
while evaluating 'dischargeProperties' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:609:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:538:137:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:392:44:
while evaluating the attribute 'sources' of the derivation 'etc' at /nix/store/bzp8hl2skgaj8qir935vprny6p0xiq0k-nixos-21.05.906.cedcf2565c6/nixos/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix:20:20, called from undefined position:
while evaluating the attribute 'source' at undefined position:
while evaluating 'g' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:298:19, called from undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:140:72, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:301:20:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:525:9:
while evaluating the option `environment.etc.dbus-1.source':
while evaluating the attribute 'mergedValue' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:557:5:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:559:17, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:559:12:
while evaluating 'check' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:349:15, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:559:22:
while evaluating the attribute 'serviceDirectories' of the derivation 'dbus-1' at /nix/store/bzp8hl2skgaj8qir935vprny6p0xiq0k-nixos-21.05.906.cedcf2565c6/nixos/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:358:14, called from undefined position:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:570:27:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:559:17, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:559:12:
while evaluating 'check' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:349:15, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:559:22:
while evaluating the attribute 'passAsFile' of the derivation 'system-path' at /nix/store/bzp8hl2skgaj8qir935vprny6p0xiq0k-nixos-21.05.906.cedcf2565c6/nixos/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating the attribute 'passAsFile' at /nix/store/bzp8hl2skgaj8qir935vprny6p0xiq0k-nixos-21.05.906.cedcf2565c6/nixos/pkgs/build-support/buildenv/default.nix:77:5:
while evaluating the attribute 'buildCommand' of the derivation 'nixos-manpages' at /nix/store/bzp8hl2skgaj8qir935vprny6p0xiq0k-nixos-21.05.906.cedcf2565c6/nixos/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating the attribute 'buildCommand' of the derivation 'manual-olinkdb' at /nix/store/bzp8hl2skgaj8qir935vprny6p0xiq0k-nixos-21.05.906.cedcf2565c6/nixos/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating the attribute 'buildCommand' of the derivation 'nixos-manual-combined' at /nix/store/bzp8hl2skgaj8qir935vprny6p0xiq0k-nixos-21.05.906.cedcf2565c6/nixos/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating the attribute 'buildCommand' of the derivation 'generated-docbook' at /nix/store/bzp8hl2skgaj8qir935vprny6p0xiq0k-nixos-21.05.906.cedcf2565c6/nixos/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating the attribute 'buildCommand' of the derivation 'options-docbook.xml' at /nix/store/bzp8hl2skgaj8qir935vprny6p0xiq0k-nixos-21.05.906.cedcf2565c6/nixos/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating 'substFunction' at /nix/store/bzp8hl2skgaj8qir935vprny6p0xiq0k-nixos-21.05.906.cedcf2565c6/nixos/nixos/lib/make-options-doc/default.nix:28:19, called from /nix/store/bzp8hl2skgaj8qir935vprny6p0xiq0k-nixos-21.05.906.cedcf2565c6/nixos/nixos/lib/make-options-doc/default.nix:37:54:
while evaluating the attribute 'default' at /nix/store/bzp8hl2skgaj8qir935vprny6p0xiq0k-nixos-21.05.906.cedcf2565c6/nixos/lib/options.nix:187:44:
while evaluating 'scrubOptionValue' at /nix/store/bzp8hl2skgaj8qir935vprny6p0xiq0k-nixos-21.05.906.cedcf2565c6/nixos/lib/options.nix:206:22, called from /nix/store/bzp8hl2skgaj8qir935vprny6p0xiq0k-nixos-21.05.906.cedcf2565c6/nixos/lib/options.nix:187:54:
while evaluating 'isDerivation' at /nix/store/bzp8hl2skgaj8qir935vprny6p0xiq0k-nixos-21.05.906.cedcf2565c6/nixos/lib/attrsets.nix:327:18, called from /nix/store/bzp8hl2skgaj8qir935vprny6p0xiq0k-nixos-21.05.906.cedcf2565c6/nixos/lib/options.nix:207:8:
while evaluating the attribute 'default' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/blockchain/ethereum/geth.nix:110:9:
while evaluating the attribute 'go-ethereum.geth' at undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/misc/documentation.nix:32:18, called from undefined position:
while evaluating 'callPackageWith' at /home/alendvai/workspace/nixos/nixpkgs/lib/customisation.nix:117:35, called from /etc/nixos/config-serlap.nix:42:30:
while evaluating 'makeOverridable' at /home/alendvai/workspace/nixos/nixpkgs/lib/customisation.nix:67:24, called from /home/alendvai/workspace/nixos/nixpkgs/lib/customisation.nix:121:8:
anonymous function at /home/alendvai/workspace/nixos/nixpkgs/pkgs/applications/blockchains/go-ethereum.nix:1:1 called without required argument 'libobjc', at /home/alendvai/workspace/nixos/nixpkgs/lib/customisation.nix:69:16
```

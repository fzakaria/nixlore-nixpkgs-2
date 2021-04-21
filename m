From: "RonanMacF" <RonanMacF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Infinite Recursion limit installing neovim
Date: Wed, 21 Apr 2021 18:07:21 +0000
Message-ID: <120096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120096
X-GitHub-Login: RonanMacF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
running `home-manager switch` provides the following error with a minimal `home.nix`

```
unpacking channels...
error: while evaluating the attribute 'buildCommand' of the derivation 'home-manager-generation' at /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:197:11:
while evaluating the attribute 'text' of the derivation 'activation-script' at /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:197:11:
while evaluating 'mkCmd' at /Users/ronan/.nix-defexpr/channels/home-manager/modules/home-environment.nix:502:17, called from undefined position:
while evaluating the attribute 'data' at /Users/ronan/.nix-defexpr/channels/home-manager/modules/lib/dag.nix:91:37:
while evaluating the attribute 'data' at /Users/ronan/.nix-defexpr/channels/home-manager/modules/lib/dag.nix:85:9:
while evaluating the attribute 'data' at undefined position:
while evaluating 'g' at /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/lib/attrsets.nix:294:19, called from undefined position:
while evaluating anonymous function at /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/lib/modules.nix:139:72, called from /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/lib/attrsets.nix:297:20:
while evaluating the attribute 'value' at /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/lib/modules.nix:523:9:
while evaluating the option `home.activation.copyFonts.data':
while evaluating the attribute 'mergedValue' at /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/lib/modules.nix:555:5:
while evaluating the attribute 'values' at /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/lib/modules.nix:549:9:
while evaluating the attribute 'values' at /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/lib/modules.nix:648:7:
while evaluating anonymous function at /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/lib/modules.nix:535:28, called from /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/lib/modules.nix:535:17:
while evaluating definitions from `/Users/ronan/.nix-defexpr/channels/home-manager/modules/targets/darwin/fonts.nix':
while evaluating 'dischargeProperties' at /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/lib/modules.nix:607:25, called from /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/lib/modules.nix:536:137:
while evaluating the attribute 'value' at /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/lib/modules.nix:390:44:
while evaluating the attribute 'passAsFile' of the derivation 'home-manager-fonts' at /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:197:11:
while evaluating the attribute 'passAsFile' at /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/pkgs/build-support/buildenv/default.nix:77:5:
while evaluating the attribute 'meta.outputsToInstall' at /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:384:19:
while evaluating the attribute 'meta' at /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/pkgs/applications/editors/neovim/wrapper.nix:111:5:
while evaluating the attribute 'package' at undefined position:
while evaluating 'g' at /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/lib/attrsets.nix:294:19, called from undefined position:
while evaluating anonymous function at /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/lib/modules.nix:139:72, called from /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/lib/attrsets.nix:297:20:
while evaluating the attribute 'value' at /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/lib/modules.nix:523:9:
while evaluating the option `programs.neovim.package':
while evaluating the attribute 'mergedValue' at /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/lib/modules.nix:555:5:
while evaluating the attribute 'values' at /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/lib/modules.nix:549:9:
while evaluating anonymous function at /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/lib/modules.nix:545:19, called from /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/lib/modules.nix:545:14:
while evaluating the attribute 'value._type' at /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/lib/modules.nix:646:73:
while evaluating the attribute 'value.content' at /nix/store/a0i53yvm44v4avy3n8hmbzlb672vr526-nixpkgs-21.05pre283745.93184413f21/nixpkgs/lib/modules.nix:706:14:
while evaluating the attribute 'default' at /Users/ronan/.nix-defexpr/channels/home-manager/modules/programs/neovim.nix:157:9:
while evaluating the attribute 'neovim-unwrapped' at /nix/store/syra4zq6zmc99fczzl778yw0rvk3w7ac-source/flake.nix:15:9:
while evaluating the attribute 'packages.x86_64-darwin.neovim' at /nix/store/l2nixghz5q3p8chjskqmwwfsz0p2krif-source/contrib/flake.nix:98:18:
while evaluating the attribute 'neovim-unwrapped.overrideAttrs' at /nix/store/syra4zq6zmc99fczzl778yw0rvk3w7ac-source/flake.nix:15:9:
while evaluating the attribute 'packages.x86_64-darwin.neovim' at /nix/store/l2nixghz5q3p8chjskqmwwfsz0p2krif-source/contrib/flake.nix:98:18:
infinite recursion encountered, at /nix/store/l2nixghz5q3p8chjskqmwwfsz0p2krif-source/contrib/flake.nix:98:18

There are 98 unread and relevant news items.
Read them by running the command 'home-manager news'.
```

**Additional context**
entire home.nix
```
{ Config, pkgs, ... }:

{
  programs.home-manager.enable = true;
  home.username = "ronan";
  home.homeDirectory = "/Users/ronan";
  programs.neovim = {
    enable = true;
  };
}
```

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.3.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(ronan): `"home-manager, nixpkgs-21.05pre283745.93184413f21"`
 - nixpkgs: `/Users/ronan/.nix-defexpr/channels/nixpkgs
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120096

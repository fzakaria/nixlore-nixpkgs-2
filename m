From: "shadowrylander" <shadowrylander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Review lib module extension
Date: Fri, 30 Oct 2020 05:49:04 +0000
Message-ID: <102133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102133
X-GitHub-Login: shadowrylander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Hello!

I would appreciate it if someone could review the [set of modules](https://github.com/shadowrylander/shadowrylander/tree/system/etc/nixos/shared/global/lib) I'm using to [extend `lib`](https://github.com/shadowrylander/shadowrylander/blob/system/etc/nixos/flake.nix#L75); I'm attempting to import a [global set of modules](https://github.com/shadowrylander/shadowrylander/tree/system/etc/nixos/shared/global), but when using a [function](https://github.com/shadowrylander/shadowrylander/blob/system/etc/nixos/shared/global/lib/default.nix#L34) to generate a list of modules to import, it seems as though several attributes from sets in the modules are being interpreted by nix as options:
```nix
error: --- ThrownError ------------------------------------------------------------------------------------------------------------ nix
The option `configs' does not exist. Definition values:
- In `/etc/nixos/shared/global/lib/paths.nix': "/etc/nixos/configs"
```
Or are seemingly absent, whether they be modules present in `lib` from before (note that the error directly below should now stem from [here](https://github.com/shadowrylander/shadowrylander/blob/system/etc/nixos/shared/global/raspberryPi.nix)):
```nix
error: --- UndefinedVarError --- nix
at: (189:31) in file: /nix/store/g3ymjp3lc6wvx49q2pj2d92c4nf9yjvl-source/flake.nix

   188|             config = {
   189|                 environment = lib.mkMerge [{ systemPackages = with pkgs; [ raspberrypi-tools ]; }];
      |                               ^
   190|                 boot.kernelParams = ["cma=256M"];

undefined variable 'mkMerge'
```
Or functions and attribute sets I have added myself:
```nix
error: --- EvalError --- nix
at: (18:26) in file: /etc/nixos/shared/global/imd.nix

    17|             virtualisation = lib.mkIf (!_lib.vars.minimal) {
    18|                 inherit (_lib.virtualisation) docker podman;
      |                          ^
    19|                 libvirtd.enable = true;

attribute 'virtualisation' missing
```
Any help will be greatly appreciated!

**To Reproduce**
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.0, NixOS, 21.03.20201011.9e51c25 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 3.0pre20200829_f156513`
 - channels(root): `"nixos-21.03pre248308.5d0e2dedd55"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102133

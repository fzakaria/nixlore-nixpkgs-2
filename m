From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtwebkit marked as insecure causes nixos-unstable to fail evaluation for dbus
Date: Sat, 26 Nov 2022 20:19:27 +0000
Message-ID: <203111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203111
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Due to `qtwebkit-5.212.0-alpha4` being marked as insecure, it is preventing the `serviceDirectories` variable in `nixos/modules/services/system/dbus.nix` from being evaluated. Even if Qt or qtwebkit are not explicitly specified, it still causes this error message.
```
error: Package ‘qtwebkit-5.212.0-alpha4’ in /nix/store/rhpn666sxdwxdlksvmg49v81r5dcx33s-source/pkgs/development/libraries/qt-5/qtModule.nix:72 is marked as insecure, refusing to evaluate.


       Known issues:
        - QtWebkit upstream is unmaintained and receives no security updates, see https://blogs.gnome.org/mcatanzaro/2022/11/04/stop-using-qtwebkit/

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) for `nixos-rebuild` you can add ‘qtwebkit-5.212.0-alpha4’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "qtwebkit-5.212.0-alpha4"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘qtwebkit-5.212.0-alpha4’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "qtwebkit-5.212.0-alpha4"
              ];
            }



       … while evaluating 'handleEvalIssue'

       at /nix/store/rhpn666sxdwxdlksvmg49v81r5dcx33s-source/pkgs/stdenv/generic/check-meta.nix:227:38:

          226|
          227|   handleEvalIssue = { meta, attrs }: { reason , errormsg ? "" }:
             |                                      ^
          228|     let

       … from call site

       at /nix/store/rhpn666sxdwxdlksvmg49v81r5dcx33s-source/pkgs/stdenv/generic/check-meta.nix:385:16:

          384|         {
          385|           no = handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; };
             |                ^
          386|           warn = handleEvalWarning { inherit meta attrs; } { inherit (validity) reason errormsg; };

       … while evaluating the attribute 'no'

       at /nix/store/rhpn666sxdwxdlksvmg49v81r5dcx33s-source/pkgs/stdenv/generic/check-meta.nix:385:11:

          384|         {
          385|           no = handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; };
             |           ^
          386|           warn = handleEvalWarning { inherit meta attrs; } { inherit (validity) reason errormsg; };

       … while evaluating the attribute 'handled'

       at /nix/store/rhpn666sxdwxdlksvmg49v81r5dcx33s-source/pkgs/stdenv/generic/check-meta.nix:383:7:

          382|       # or, alternatively, just output a warning message.
          383|       handled =
             |       ^
          384|         {

       … while evaluating the attribute 'passAsFile'

       at /nix/store/rhpn666sxdwxdlksvmg49v81r5dcx33s-source/pkgs/build-support/buildenv/default.nix:77:5:

           76|     # XXX: The size is somewhat arbitrary
           77|     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
             |     ^
           78|   }

       … while evaluating the attribute 'passAsFile' of the derivation 'qt-full-5.15.7'

       at /nix/store/rhpn666sxdwxdlksvmg49v81r5dcx33s-source/pkgs/stdenv/generic/make-derivation.nix:270:7:

          269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          270|       name =
             |       ^
          271|         let

       … while evaluating the attribute 'passAsFile'

       at /nix/store/rhpn666sxdwxdlksvmg49v81r5dcx33s-source/pkgs/build-support/buildenv/default.nix:77:5:

           76|     # XXX: The size is somewhat arbitrary
           77|     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
             |     ^
           78|   }

       … while evaluating the attribute 'passAsFile' of the derivation 'system-path'

       at /nix/store/rhpn666sxdwxdlksvmg49v81r5dcx33s-source/pkgs/stdenv/generic/make-derivation.nix:270:7:

          269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          270|       name =
             |       ^
          271|         let

       … while evaluating 'check'

       at /nix/store/rhpn666sxdwxdlksvmg49v81r5dcx33s-source/lib/types.nix:482:15:

          481|       descriptionClass = "noun";
          482|       check = x: isCoercibleToString x && builtins.substring 0 1 (toString x) == "/";
             |               ^
          483|       merge = mergeEqualOption;

       … from call site

       at /nix/store/rhpn666sxdwxdlksvmg49v81r5dcx33s-source/lib/modules.nix:749:22:

          748|       if isDefined then
          749|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |                      ^
          750|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … while evaluating anonymous lambda

       at /nix/store/rhpn666sxdwxdlksvmg49v81r5dcx33s-source/lib/modules.nix:749:17:

          748|       if isDefined then
          749|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |                 ^
          750|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … from call site

       at /nix/store/rhpn666sxdwxdlksvmg49v81r5dcx33s-source/lib/modules.nix:749:12:

          748|       if isDefined then
          749|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |            ^
          750|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … while evaluating the attribute 'value'

       at /nix/store/rhpn666sxdwxdlksvmg49v81r5dcx33s-source/lib/modules.nix:760:27:

          759|     optionalValue =
          760|       if isDefined then { value = mergedValue; }
             |                           ^
          761|       else {};

       … while evaluating anonymous lambda

       at /nix/store/rhpn666sxdwxdlksvmg49v81r5dcx33s-source/lib/types.nix:492:14:

          491|       merge = loc: defs:
          492|         map (x: x.value) (filter (x: x ? value) (concatLists (imap1 (n: def:
             |              ^
          493|           imap1 (m: def':

       … from call site

       … while evaluating the attribute 'serviceDirectories' of the derivation 'dbus-1'

       at /nix/store/rhpn666sxdwxdlksvmg49v81r5dcx33s-source/pkgs/stdenv/generic/make-derivation.nix:270:7:

          269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          270|       name =
             |       ^
          271|         let

       … while evaluating 'check'
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Try running `nix build` or `nix-build` of a derivation that is defined in `config.system.build` in a nixOS definition.

### Expected behavior
`dbus` should evaluate and run.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

Using  `nixos-unstable` in a project but `nixos-22.05` on host

### Notify maintainers

@worldofpeace
@qknight
@ttuegel
@periklis
@bkchr

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.71, NixOS, 22.05 (Quokka), 22.05.4274.cf63ade6f74`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"expidus, nixos-22.05"`
 - channels(ross): `"expidus"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203111

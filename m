From: "kephas" <kephas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: factor is not runnable
Date: Wed, 01 Sep 2021 16:26:09 +0000
Message-ID: <136400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136400
X-GitHub-Login: kephas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When installed, `factor` fails with warnings and an error.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install `factor-lang`
2. run `factor`

### Expected behavior
`factor`'s UI appears.

### Screenshots
```console
$ nix-shell '<nixpkgs>' -A factor-lang
[nix-shell:~/]$ /nix/store/l4k3np765pki61gd25h9vx7gni3ns42y-factor-lang-0.98/bin/factor     
Gtk-Message: 18:16:18.483: Failed to load module "atk-bridge"

(factor:627002): Gtk-WARNING **: 18:16:18.636: Unable to locate theme engine in module_path: "adwaita",
Error in thread 23 (UI update, [ self ui-thread set-global update-ui-loop ]):

invalid-pixel-format-attributes
world      T{ world f ~array~ ~array~ f f ~vector~ ~array~ ~debugger~ t t f...
attributes { windowed double-buffered }

(U) Quotation: [ set-namestack init-catchstack self quot>> call => stop ]
(O) Word: update-ui-loop
(O) Word: update-ui
(O) Word: notify-queued
(O) Method: M\ world graft*
(O) Method: M\ gtk-ui-backend (open-window)
(O) Word: configure-gl
(O) Word: <pixel-format>
(O) Word: invalid-pixel-format-attributes
(O) Method: M\ object throw
(U) Quotation: [
        OBJ-CURRENT-THREAD special-object error-thread set-global
        current-continuation => error-continuation set-global
        [ original-error set-global ] [ rethrow ] bi
    ]
```
### Notify maintainers
@vrthra @spacefrogg

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.0-7-amd64, Debian GNU/Linux, 11 (bullseye)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.12`
 - channels(pierre): `"nixpkgs-21.11pre293448.2a1c29ef4ba"`
 - nixpkgs: `/home/pierre/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: factor-lang
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136400

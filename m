From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME Shell extensions: gsettings does not find the schema.
Date: Sat, 04 Jul 2020 12:17:56 +0000
Message-ID: <92265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92265
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

On NixOS (20.03), `gsettings` tool cannot be used to configure parameters of GNOME Shell extensions, even when they are installed in system profile.

An example with [`caffeine`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome-3/extensions/caffeine/default.nix):
```console
$ gsettings set org.gnome.shell.extensions.caffeine show-indicator false
No such schema “org.gnome.shell.extensions.caffeine”
```
This seems to be a common problem for all extensions.

**To Reproduce**

1. Install some GNOME Shell extension in system profile. An example for `caffeine`:
  ```nix
 # /etc/nixos/configuration.nix
 { config, pkgs, ... }:
 { # ...
   environment.systemPackages = [ #...
     pkgs.gnomeExtensions.caffeine
   ];
 }
  ```
2. Log in with GNOME 3 desktop.

3. Activate GNOME Shell extensions in Gnome Tweaks. (Not sure if this step is important.)

4. Try to change parameters of some extensions using `gsettings`. An example with `caffeine`:
  ```console
  $ gsettings set org.gnome.shell.extensions.caffeine show-indicator false
  No such schema “org.gnome.shell.extensions.caffeine”
  ```
**Expected behavior**

`gsettings` should change parameters as requested. Required schema should be found automatically.

**Additional context**

 1. On Ubuntu (20.04), `gsettings` automatically finds the schema for extensions installed system-wide (with `apt`).

 2. Apparently, `gsettings` is expected not to find the schema for extensions installed into user directory automatically: [No such schema “org.gnome.shell.extensions.dash-to-dock”](https://github.com/micheleg/dash-to-dock/issues/871).

**Notify maintainers**

**Metadata**
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.50-hardened, NixOS, 20.03.2437.d6260a33e43 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(alexey): `""`
 - channels(root): `"nixos-20.03.2437.d6260a33e43"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/92265

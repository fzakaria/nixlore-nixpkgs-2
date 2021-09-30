From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rhythmbox Python plugins don't work
Date: Thu, 30 Sep 2021 20:39:02 +0000
Message-ID: <140078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140078
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Rhythmbox ships a bunch of plugins that are written in Python, but they don't seem to work in Rhythmbox as it's currently packaged.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `rhythmbox`
2. Look in the settings, in the plugins tab
3. Observe that a large number of plugins (e.g. for replaygain support) are missing

### Expected behavior
Rhythmbox's Python plugins should be usable.

### Additional context
I got some way towards fixing this with the following overlay:

```nix
  (self: super: {
    rhythmbox = super.rhythmbox.overrideAttrs (old: {
      configureFlags = (old.configureFlags or []) ++ [
        "--enable-python"
      ];
      buildInputs = (old.buildInputs or []) ++ [
        super.python3Packages.pygobject3
        super.gobject-introspection
      ];
    });
  })
```

which at least makes the Python plugins show up in the settings menu, but enabling them fails, printing the following to xsession-errors:

```
Sep 30 21:33:15 the .rhythmbox-wrap[743623]: Error initializing Python Plugin Loader: PyGObject initialization failed
Sep 30 21:33:15 the xsession[743623]: ImportError: could not import gobject (error was: ModuleNotFoundError("No module named 'gi'"))
Sep 30 21:33:15 the .rhythmbox-wrap[743623]: Please check the installation of all the Python related packages required by libpeas and try again
Sep 30 21:33:15 the .rhythmbox-wrap[743623]: Loader 'python3' is not a valid PeasPluginLoader instance
```

I tried setting `strictDeps = false;` as suggested in other issues related to gobject-introspection, and also adding gobject-introspection to nativeBuildInputs, but couldn't get any closer to getting the plugins working.

### Notify maintainers
@rasendubi

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.63, NixOS, 21.05.3065.b3083bc6933 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(ash): `"home-manager-21.05, nixos-unstable-21.11pre318500.51bcdc4cdaa"`
 - channels(root): `"nixos-21.05.3065.b3083bc6933"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/140078

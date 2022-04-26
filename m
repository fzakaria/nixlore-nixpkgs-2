From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: godot: godot-export-templates not detected
Date: Tue, 26 Apr 2022 19:35:42 +0000
Message-ID: <170468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170468
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The Godot IDE (`pkgs.godot`) does not automatically find the templates provided
by `pkgs.godot-export-templates`, even when added to the environment.

### Steps To Reproduce

Steps to reproduce the behavior:

1. Run `nix shell nixpkgs#godot nixpkgs#godot-export-templates`
2. Run `godot --editor`
3. In Godot's menu: `Editor` -> `Manage Export Template...`
4. "Export templates are missing. Download them or install from a file."

### Expected behavior

Godot should detect the location of the export templates provided by the
package `pkgs.godot-export-templates`.

### Additional context

According to the manual page [godot(6)], the program is looking for those files
to be placed in `$XDG_DATA_HOME/godot/templates` or
`~/.local/share/godot/templates`.

[godot(6)]: https://github.com/godotengine/godot/blob/922348f/misc/dist/linux/godot.6#L160

`pkgs.godot` could perhaps include the templates from
`pkgs.godot-export-templates` by default and be patched or wrapped to register
the templates' path?

### Notify maintainers

CC: @Twey

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170468

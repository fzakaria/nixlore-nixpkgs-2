From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: uwsgi 2.0.21: python plugin doesn't work
Date: Wed, 28 Jun 2023 18:35:53 +0000
Message-ID: <240391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240391
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When overriding the `plugins` argument in the [nix-expression for uwsgi](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/servers/uwsgi/default.nix) so that it contains `"python3"`, the uwsgi is not built with a working python plugin.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a file `shell.nix` with the following content:
```nix
{
  pkgs ? import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/refs/tags/23.05.tar.gz";
    sha256 = "10wn0l08j9lgqcw8177nh2ljrnxdrpri7bp0g7nvrsn9rkawvlbf";
  }) {
    config = {};
    overlays = [
      (final: prev: {
        uwsgi = prev.uwsgi.override {
          plugins = [ "python3" ];
        };
      })
    ];
  }
}: pkgs.mkShell {
  name = "uwsgi-shell";
  buildInputs = [ pkgs.uwsgi ];
  shellHook = ''uwsgi --plugins-list'';
}
```
2. Run `nix-shell`
3. Observe the output does not contain `0: python`

### Expected behavior
I expect "0: python" to show up in the "loaded request plugins" list when running `uwsgi --plugins-list` in the nix shell above and regognize the option `--wsgi-file` (https://uwsgi-docs.readthedocs.io/en/latest/Options.html?highlight=%22wsgi-file%22#wsgi-file).

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/11145016/d026e321-0d2f-4c21-b528-7f52de72ed8e)

### Notify maintainers

@abbradar @schneefux @globin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240391

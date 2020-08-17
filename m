From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xdg-utils: add missing dependencies
Date: Mon, 17 Aug 2020 10:54:35 +0000
Message-ID: <95675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95675
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add coreutils to PATH, because the xdg scripts use other not yet provided coreutils like head.
  This makes the custom 'cut' and 'sort' functions obsolete.
  Remove double quotes around $out because $out contains no Bash field separators.
- Replace all instances of 'which' with 'type -P'.
  The previous sed command only replaced instances with a leading space.

#### Reproduce
```bash
firefox=$(nix-build --no-out-link '<nixpkgs>' -A firefox)
xdgUtils=$(nix-build --no-out-link '<nixpkgs>' -A xdg_utils)
env -i XDG_DATA_DIRS=$firefox/share PATH=$firefox/bin $xdgUtils/bin/xdg-mime query default x-scheme-handler/http
## Output before this patch:
# /nix/store/.../bin/xdg-mime: line 1031: head: command not found
# /nix/store/.../bin/xdg-mime: line 1031: head: command not found
# /nix/store/.../bin/xdg-mime: line 1031: head: command not found
# /nix/store/.../bin/xdg-mime: line 1031: head: command not found
# /nix/store/.../bin/xdg-mime: line 947: basename: command not found
## Output after this patch:
# firefox.desktop
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95675
base-commit: 240db8476ad536da42190db1a6dc4e95065e4d48

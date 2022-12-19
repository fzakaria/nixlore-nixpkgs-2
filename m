From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kwin becomes unresponsive, upstream bug?
Date: Mon, 19 Dec 2022 15:48:36 +0000
Message-ID: <206868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206868
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using Alt + Tab often, all windows freeze.

This seems to be a known upstream bug: https://bugs.kde.org/show_bug.cgi?id=457847#c22 Nevertheless I wanted to report here for documentation and to simplify debugging for other people.

A temporary workaround seems to be to restart `kwin` from a terminal (use Ctrl+Alt+F6 to get there):

```
systemctl --user restart plasma-kwin_x11
```

The underlying issue is probably a buggy version of mesa, 22.2. When downgrading mesa with an overlay like this, it should work:

```
            nixpkgs.overlays = [(self: super: {
              inherit (import nixpkgs-22-05 { inherit system; })
                mesa
              ;
            })];
```

A new version of mesa will be released before the end of the year, containing the fix. This issue here can be closed when the corresponding version bump has landed in nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206868

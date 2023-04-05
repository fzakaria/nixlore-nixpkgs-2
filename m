From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: regularly scheduled patchset update
Date: Wed, 05 Apr 2023 21:24:29 +0000
Message-ID: <224500.c1498181382@nixpkgs.nixlore.dev>
In-Reply-To: <224500@nixpkgs.nixlore.dev>
References: <224500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224500#issuecomment-1498181382
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 76973ae3b30a88ea415f27ff53809ab8f452e2ec `qt5: regularly scheduled patchset update` broke `qt5.qtwayland` in `staging`:

```
$ nix build --no-link -f. -L qt5.qtwayland
qtwayland> qmakePrePhase
qtwayland> qtPreHook
qtwayland> unpacking sources
qtwayland> unpacking source archive /nix/store/j83dzn2r3w3ify5zb5rcs1pj6lfrfnqr-qtwayland-df41e7e
qtwayland> source root is qtwayland-df41e7e
qtwayland> patching sources
qtwayland> applying patch /nix/store/lvgbasb9nczf3b9qdr2rp2667ljswx8k-qtwayland-app_id.patch
qtwayland> patching file src/client/qwaylandwindow.cpp
qtwayland> Hunk #1 succeeded at 164 (offset -3 lines).
qtwayland> applying patch /nix/store/m79nczgdf2s95v36lldhxp3igddi9np1-0080-Client-set-constraint-adjustments-for-popups-in-xdg.patch
qtwayland> patching file src/plugins/shellintegration/xdg-shell/qwaylandxdgshell.cpp
qtwayland> Hunk #1 FAILED at 437.
qtwayland> 1 out of 1 hunk FAILED -- saving rejects to file src/plugins/shellintegration/xdg-shell/qwaylandxdgshell.cpp.rej
```

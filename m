From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs: slash-terminate comp-eln-load-path
Date: Thu, 24 Dec 2020 23:58:37 +0000
Message-ID: <107551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107551
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Emacs just concatenates the version and hash to the string provided in `comp-eln-load-path` (see https://github.com/emacs-mirror/emacs/blob/feature/native-comp/src/comp.c#L4088), so directories must end with a slash (@AndreaCorallo, is this intended?). Otherwise, we get paths like "/nix/store/akx3lh6h8vyj63xgi396mylbhn3lmc4p-emacs-gcc-20201217.0/share/emacs/native-lisp28.0.50-x86_64-pc-linux-gnu-c50f2f5ede36309a94931f324ed27b53".

See https://github.com/nix-community/emacs-overlay/issues/74

###### Things done

- Built on platform(s)
   - [x] NixOS
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107551
base-commit: a69415ef86ce2a70ce2558462d6b565c6af2ef74

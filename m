From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_treewide:_sha512_=E2=86=92_hash?=
Date: Sat, 16 Sep 2023 21:03:17 +0000
Message-ID: <255512.c1722315782@nixpkgs.nixlore.dev>
In-Reply-To: <255512@nixpkgs.nixlore.dev>
References: <255512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255512#issuecomment-1722315782
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That sounds like it stems from a split in the community where to move on this topic (whether to prefer SRI and how strongly), which seems very much like that RFC.

BTW, going by what's in nixpkgs, there doesn't seem to be that much of a split on how to represent sha512 hashes:
- 3 are in “nix32” format;
- 167 are hex-encoded... plus 10188 more in `texlive/tlpdb.nix` (which seems auto-generated)
- 13660 are in base64.

You can reproduce that with
```zsh
set -A formats "hex" "[0-9A-Fa-f]{128}" "nix32" "[0-9a-fg-np-z]{103}" "base64" "(sha512-)?[A-Za-z0-9+/]{86}={2}"
for format regex in "${(@kv)formats}"; do
  echo -n "$format: "
  rg -c -g "*.nix" "['\"]${regex}['\"]" | cut -d: -f2 | paste -sd+ | bc
done
```

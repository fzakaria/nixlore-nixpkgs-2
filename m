From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] man-pages: Make it findable by manpages
Date: Tue, 29 Sep 2020 00:11:31 +0000
Message-ID: <99051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99051
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Previously `nix-shell -p man-pages` wouldn't work, because `man` by
default looks up man pages only for the packages that appear in PATH.
Since man-pages didn't have anything in $out/bin though, it wouldn't be
put on PATH.

This fixes that by just creating an empty $out/bin


###### Things done

- [x] Tested with `nix-shell -p manpages -I nixpkgs=$PWD --run 'man getchar'`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99051
base-commit: 09eb860c995d4b8d875c6322fe573cc01918e357

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 5.10.1 -> 5.11.0
Date: Sun, 14 Feb 2021 11:53:28 +0000
Message-ID: <113109.c778767104@nixpkgs.nixlore.dev>
In-Reply-To: <113109@nixpkgs.nixlore.dev>
References: <113109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113109#issuecomment-778767104
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113109` at 3e0a8185 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- calibre <https://gist.github.com/50ed6faa874d6a2e8e2c78d3e58716ca>

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

`patches` should be a list.
Near pkgs/applications/misc/calibre/default.nix:37:3:
```
   |
37 |   patches = [
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/calibre/default.nix:178:5:
```
    |
178 |     license = with licenses; if unrarSupport then unfreeRedistributable else gpl3;
    |     ^
```
- warning: unused-argument

Unused argument: `makeDesktopItem`.
Near pkgs/applications/misc/calibre/default.nix:24:3:
```
   |
24 | , makeDesktopItem
   |   ^
```

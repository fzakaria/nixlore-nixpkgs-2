From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmlgui: unstable-2022-05-24 -> unstable-2022-09-15
Date: Sat, 17 Sep 2022 13:58:56 +0000
Message-ID: <191336.r1111439449@nixpkgs.nixlore.dev>
In-Reply-To: <191336@nixpkgs.nixlore.dev>
References: <191336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191336#pullrequestreview-1111439449
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 191336` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- mmlgui

---

Result of `nixpkgs-review pr 191336` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- mmlgui

---

Works fine on both, LGTM. Upstream added a CMake build system but that unconditionally adds a full vendored libvgm build with all emulation cores, which adds the WonderSwan core, which has unclear licensing.

https://github.com/NixOS/nixpkgs/blob/823e2c9b0a0ec8b61b6583f48338072f137b6889/pkgs/development/libraries/libvgm/default.nix#L114-L118

So I think we'll stick with the Makefile for now, maybe I'll make a PR to only build the supported chips at a later point.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>

From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lvm2: 2.03.12 -> 2.03.14
Date: Sat, 08 Jan 2022 19:42:54 +0000
Message-ID: <142369.c1008123888@nixpkgs.nixlore.dev>
In-Reply-To: <142369@nixpkgs.nixlore.dev>
References: <142369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142369#issuecomment-1008123888
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lvm2-2_02` only seems to be used for `lvm2` in the musl case, which has been introduced in 2cc29125a722d913a80aaf94c51bdd72219aac07 (cc @yu-re-ka )

It reuses code from `pkgs/os-specific/linux/lvm2/common.nix`, but that's apparently not so common anymore (due to the diff in https://github.com/NixOS/nixpkgs/commit/e764c08e81b14f3a903986b422bb262e7d5fe51a#diff-a08d5d982411588d4dfcbaf871f5bfa36087458fb85488cba3d7fa31cf9fb4faR61-R62).

I'll remove the `common.nix` file, and will copy the two build recipes in `pkgs/os-specific/linux/lvm2/2_*.nix`. PR incoming :-)

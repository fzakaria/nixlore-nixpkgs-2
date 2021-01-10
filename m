From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfsTools: unconditionally build with lz4Support
Date: Sun, 10 Jan 2021 11:56:39 +0000
Message-ID: <108936.rc554556649@nixpkgs.nixlore.dev>
In-Reply-To: <108936.rc554554655@nixpkgs.nixlore.dev>
References: <108936@nixpkgs.nixlore.dev> <108936.rc554554655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108936#discussion_r554556649
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/squashfs/default.nix b/pkgs/tools/filesystems/squashfs/default.nix
> @@ -1,6 +1,6 @@
>  { stdenv, fetchFromGitHub, zlib, xz
>  , lz4 ? null

If this was called from a Nixpkgs without (a working) lz4, it'd end the eval because of a missing argument if no default was supplied.

Since that's a very unlikely scenario, we could just assume lz4 is always there and force lz4Support because I can't think of much of a reason to want to build it without either (we don't have anything like proper USE-flags yet).

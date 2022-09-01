From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: disable whitespace-sensitive tests for binutils-2.39
Date: Thu, 01 Sep 2022 22:45:16 +0000
Message-ID: <189087.rc961158218@nixpkgs.nixlore.dev>
In-Reply-To: <189087.rc961155358@nixpkgs.nixlore.dev>
References: <189087@nixpkgs.nixlore.dev> <189087.rc961155358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189087#discussion_r961158218
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
> @@ -84,6 +84,13 @@ stdenv.mkDerivation rec {
>    postPatch =
>    ''
>      patchShebangs .
> +
> +    find | fgrep cdvecfill

Oh, good catch! It's a leftover if me being lazy to find out the full paths of deleted files in this phase. Dropped `find | ...` call.

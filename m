From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: add check-pc-files hook to check broken pc files
Date: Thu, 08 Sep 2022 17:40:51 +0000
Message-ID: <172347.rc966250089@nixpkgs.nixlore.dev>
In-Reply-To: <172347.patch.c9b34f760175@nixpkgs.nixlore.dev>
References: <172347@nixpkgs.nixlore.dev> <172347.patch.c9b34f760175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172347#discussion_r966250089
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -113,14 +112,6 @@ stdenv.mkDerivation rec {
> [...]
>      # patch to fix python-test
>      ./darwin.patch
> -    # in master post 8.0.0, see https://github.com/apache/arrow/pull/13182
> -    (fetchpatch {
> -      name = "fix-pkg-config.patch";
> -      stripLen = 1;
> -      excludes = [ "src/arrow/engine/arrow-substrait.pc.in" ]; # for < 8.0.0
> -      url = "https://github.com/apache/arrow/commit/a242eb17362c0352fc3291213542c48abfe18669.patch";

I don't get how this is not needed anymore.

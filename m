From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giflib: patch to fix CVE-2022-28506
Date: Sat, 14 Jan 2023 11:09:49 +0000
Message-ID: <210520.rc1070251072@nixpkgs.nixlore.dev>
In-Reply-To: <210520.patch.92535dbc02b3@nixpkgs.nixlore.dev>
References: <210520@nixpkgs.nixlore.dev> <210520.patch.92535dbc02b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210520#discussion_r1070251072
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/giflib/default.nix b/pkgs/development/libraries/giflib/default.nix
> @@ -8,7 +8,9 @@ stdenv.mkDerivation rec {
>      sha256 = "1gbrg03z1b6rlrvjyc6d41bc8j1bsr7rm8206gb1apscyii5bnii";
>    };
>  
> -  patches = lib.optional stdenv.hostPlatform.isDarwin
> +  patches = [
> +    ./cve-2022-28506.patch

Looking at the diff it looks like we might be able to use `fetchpatch` to get the patch instead of maintaining it in-tree.

https://src.fedoraproject.org/rpms/giflib/raw/2e9917bf13df114354163f0c0211eccc00943596/f/CVE-2022-28506.patch

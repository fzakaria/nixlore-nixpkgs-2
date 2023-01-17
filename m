From: "pjjw" <pjjw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giflib: patch to fix CVE-2022-28506
Date: Tue, 17 Jan 2023 19:44:52 +0000
Message-ID: <210520.rc1072719083@nixpkgs.nixlore.dev>
In-Reply-To: <210520.rc1070251072@nixpkgs.nixlore.dev>
References: <210520@nixpkgs.nixlore.dev> <210520.rc1070251072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210520#discussion_r1072719083
X-GitHub-Login: pjjw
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

nice! sourceforge was flummoxing me on getting a place to pull the patch, didn't think about fedora. thanks for being cleverer :)

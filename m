From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] suitesparse: 5.7.2 -> 5.8.1
Date: Tue, 22 Sep 2020 21:11:14 +0000
Message-ID: <98485.rc493036075@nixpkgs.nixlore.dev>
In-Reply-To: <98485.rc493031868@nixpkgs.nixlore.dev>
References: <98485@nixpkgs.nixlore.dev> <98485.rc493031868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98485#discussion_r493036075
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix
> @@ -4,32 +4,35 @@
> [...]
>  
>    nativeBuildInputs = [
> -    gnum4
>    ] ++ stdenv.lib.optional stdenv.isDarwin fixDarwinDylibNames;
>  
> -  buildInputs = [
> +  # Use compatible indexing for lapack and blas used
> +  buildInputs = assert (blas.isILP64 == lapack.isILP64); [

Yes, this should work.

See https://github.com/NixOS/nixpkgs/pull/94892#discussion_r471110250 for explanation. I thought there was an issue but cannot find it.

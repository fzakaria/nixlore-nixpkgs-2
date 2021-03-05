From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: fix cross-compilation
Date: Fri, 05 Mar 2021 08:00:46 +0000
Message-ID: <115154.rc588099401@nixpkgs.nixlore.dev>
In-Reply-To: <115154.patch.7e36d21546ec@nixpkgs.nixlore.dev>
References: <115154@nixpkgs.nixlore.dev> <115154.patch.7e36d21546ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115154#discussion_r588099401
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/expect/default.nix b/pkgs/tools/misc/expect/default.nix
> @@ -9,19 +9,27 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  buildInputs = [ tcl ];
> -  nativeBuildInputs = [ makeWrapper autoreconfHook ];
> -
> -  hardeningDisable = [ "format" ];
> +  patches = [
> +    (fetchpatch {
> +      url = "https://raw.githubusercontent.com/buildroot/buildroot/master/package/expect/0001-enable-cross-compilation.patch";

please fetch this patch from an explicit commit, not master

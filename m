From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bio-bigfile: init 1.07
Date: Mon, 09 Oct 2023 18:54:18 +0000
Message-ID: <186462.rc1350697106@nixpkgs.nixlore.dev>
In-Reply-To: <186462.patch.2b2c6f4c287c@nixpkgs.nixlore.dev>
References: <186462@nixpkgs.nixlore.dev> <186462.patch.2b2c6f4c287c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186462#discussion_r1350697106
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/kent/default.nix b/pkgs/applications/science/biology/kent/default.nix
> @@ -56,26 +53,19 @@ stdenv.mkDerivation rec {
> [...]
> +    mkdir -p $out/{bin,lib}
>  
> -    mkdir -p $out/bin $out/lib $out/inc
> -    cp $HOME/lib/jkOwnLib.a $out/lib
> -    cp $HOME/lib/jkweb.a $out/lib
> +    cp ../lib/x86_64/jkOwnLib.a $out/lib
> +    cp ../lib/x86_64/jkweb.a $out/lib
> +    cp -r ../inc $out/

All of these changes should be in a separate commit, explaining them better in the commit message, and with better comments.

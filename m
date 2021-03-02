From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tie: fix cross-compilation
Date: Tue, 02 Mar 2021 15:35:31 +0000
Message-ID: <114856.rc585668699@nixpkgs.nixlore.dev>
In-Reply-To: <114856.rc585663320@nixpkgs.nixlore.dev>
References: <114856@nixpkgs.nixlore.dev> <114856.rc585663320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114856#discussion_r585668699
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/tie/default.nix b/pkgs/development/tools/misc/tie/default.nix
> @@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    buildPhase = ''
> -    cc tie.c -o tie
> +    ${stdenv.cc.targetPrefix}cc tie.c -O2 -o tie

it's added by cc-wrapper, you can check with `export NIX_DEBUG=1` before.

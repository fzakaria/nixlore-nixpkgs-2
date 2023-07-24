From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronin: 2.0.3 -> 2.0.4
Date: Mon, 24 Jul 2023 11:44:13 +0000
Message-ID: <245041.rc1272150863@nixpkgs.nixlore.dev>
In-Reply-To: <245041.rc1272149149@nixpkgs.nixlore.dev>
References: <245041@nixpkgs.nixlore.dev> <245041.rc1272149149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245041#discussion_r1272150863
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ronin/default.nix b/pkgs/tools/security/ronin/default.nix
> @@ -15,6 +15,14 @@ bundlerEnv {
>      };
>    };
>  
> +  postBuild = ''
> +    for i in $out/bin/*; do
> +      if [[ "$i" != *"/ronin"* ]]; then

Come to think of it - there's probably some bash extglob solution too, but I've never been particularly good at those...

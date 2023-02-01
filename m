From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsctools: 1.6.0 -> 1.6.2
Date: Wed, 01 Feb 2023 23:34:51 +0000
Message-ID: <213505.rc1093851295@nixpkgs.nixlore.dev>
In-Reply-To: <213505.patch.0daf3608fc50@nixpkgs.nixlore.dev>
References: <213505@nixpkgs.nixlore.dev> <213505.patch.0daf3608fc50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213505#discussion_r1093851295
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsctools/default.nix b/pkgs/tools/security/pcsctools/default.nix
> @@ -13,20 +14,26 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-c7md8m1llvz0EQqA0qY4aGb3guGFoj+8uS4hUTzie5o=";
>    };
>  
> +  preConfigure = ''
> +    ./bootstrap
> +  '';
> +

This is exactly what `autoreconfHook` does for you, no need to do it explicitly.

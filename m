From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc: 1.9.7 -> 1.9.8 and redo package
Date: Tue, 25 Jul 2023 11:43:24 +0000
Message-ID: <245170.rc1273408848@nixpkgs.nixlore.dev>
In-Reply-To: <245170.patch.d6cb7c46b2f9@nixpkgs.nixlore.dev>
References: <245170@nixpkgs.nixlore.dev> <245170.patch.d6cb7c46b2f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245170#discussion_r1273408848
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/hedgedoc/default.nix b/pkgs/servers/web-apps/hedgedoc/default.nix
> @@ -1,73 +1,94 @@
> [...]
> +    repo = "hedgedoc";
> +    rev = version;
> +    hash = "sha256-gp1TeYHwH7ffaSMifdURb2p+U8u6Xs4JU4b4qACEIDw=";
>    };
>  
> -  nativeBuildInputs = [ which makeWrapper ];
> -  extraBuildInputs = [ python3 ];
> +  offlineCache = stdenv.mkDerivation {

Please don't roll your own yarn cache generation, we have fetchYarnDeps for this which is safe against impure things and changes to yarn

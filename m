From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feroxbuster: fix build on aarch64-linux
Date: Fri, 23 Dec 2022 10:41:36 +0000
Message-ID: <206371.rc1056234174@nixpkgs.nixlore.dev>
In-Reply-To: <206371.patch.53e77529abb3@nixpkgs.nixlore.dev>
References: <206371@nixpkgs.nixlore.dev> <206371.patch.53e77529abb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206371#discussion_r1056234174
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/feroxbuster/default.nix b/pkgs/tools/security/feroxbuster/default.nix
> @@ -18,6 +18,10 @@ rustPlatform.buildRustPackage rec {
>      hash = "sha256-B6FeY5pWW5+y/0HlVedkm8ol2z9GXgEYe5j7/uMhqsw=";
>    };
>  
> +  postPatch = ''
> +    rm .cargo/config
> +  '';
> +

please add a comment as to why this fixes the build

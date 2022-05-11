From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: build offline documentation
Date: Wed, 11 May 2022 21:58:03 +0000
Message-ID: <172016.rc870786969@nixpkgs.nixlore.dev>
In-Reply-To: <172016.rc870742206@nixpkgs.nixlore.dev>
References: <172016@nixpkgs.nixlore.dev> <172016.rc870742206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172016#discussion_r870786969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
> @@ -145,6 +152,12 @@ stdenv.mkDerivation {
>  
>    enableParallelBuilding = true;
>  
> +  nginx_doc = nginx-doc;
> +  preInstall = ''
> +    mkdir -p $doc
> +    cp -r $nginx_doc/* $doc

You can easily change the doc by overriding nginx-doc. The current code is not that nice.

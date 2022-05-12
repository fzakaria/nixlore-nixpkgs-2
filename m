From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: build offline documentation
Date: Thu, 12 May 2022 01:40:38 +0000
Message-ID: <172016.rc870878405@nixpkgs.nixlore.dev>
In-Reply-To: <172016.rc870742206@nixpkgs.nixlore.dev>
References: <172016@nixpkgs.nixlore.dev> <172016.rc870742206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172016#discussion_r870878405
X-GitHub-Login: KAction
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

It is a bit trickier due double `callPackage`, but okay, I can do it with overrides.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: build offline documentation
Date: Wed, 11 May 2022 20:47:42 +0000
Message-ID: <172016.rc870742206@nixpkgs.nixlore.dev>
In-Reply-To: <172016.patch.aa9eb4509c2b@nixpkgs.nixlore.dev>
References: <172016@nixpkgs.nixlore.dev> <172016.patch.aa9eb4509c2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172016#discussion_r870742206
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

```suggestion
  preInstall = ''
    mkdir -p $doc
    ln -s ${nginx_doc}/* $doc
```

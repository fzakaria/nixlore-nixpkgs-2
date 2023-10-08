From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: add missing nginx.8 manpage
Date: Sun, 08 Oct 2023 00:48:17 +0000
Message-ID: <258652.rc1349603364@nixpkgs.nixlore.dev>
In-Reply-To: <258652.patch.c814bbda40c6@nixpkgs.nixlore.dev>
References: <258652@nixpkgs.nixlore.dev> <258652.patch.c814bbda40c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258652#discussion_r1349603364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
> @@ -166,6 +166,9 @@ stdenv.mkDerivation {
>    preInstall = ''
>      mkdir -p $doc
>      cp -r ${nginx-doc}/* $doc
> +
> +    mkdir -p $man/share/man/man8
> +    cp man/nginx.8 $man/share/man/man8

This should use installManPage and probably be conditional on if the file exists

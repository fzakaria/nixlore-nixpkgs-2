From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Plasma 5.25
Date: Fri, 27 May 2022 00:52:23 +0000
Message-ID: <173794.rc883191298@nixpkgs.nixlore.dev>
In-Reply-To: <173794.patch.57f8d7fa0ee6@nixpkgs.nixlore.dev>
References: <173794@nixpkgs.nixlore.dev> <173794.patch.57f8d7fa0ee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173794#discussion_r883191298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kwin/default.nix b/pkgs/desktops/plasma-5/kwin/default.nix
> @@ -23,18 +25,25 @@ mkDerivation {
> [...]
>      plasma-framework libqaccessibilityclient
>  
>    ];
>    outputs = [ "out" "dev" ];
> +
> +  postPatch = ''
> +    find . -type f -name "*.py" \
> +      -exec sed -i 's,#!/usr/bin/env python3,#!${python3}/bin/python,' {} \;

We can't use patchShebangs, can we?

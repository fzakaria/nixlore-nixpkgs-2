From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitea/forgejo: create static gzip and brotli files
Date: Sun, 05 Mar 2023 18:49:20 +0000
Message-ID: <218171.rc1125715249@nixpkgs.nixlore.dev>
In-Reply-To: <218171.rc1125708348@nixpkgs.nixlore.dev>
References: <218171@nixpkgs.nixlore.dev> <218171.rc1125708348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218171#discussion_r1125715249
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
> @@ -57,7 +58,13 @@ buildGoModule rec {
>      "-X 'main.Tags=${lib.concatStringsSep " " tags}'"
>    ];
>  
> -  postInstall = ''
> +  postInstall = lib.optionalString withPreCompress ''
> +     # Create static gzip and brotli files
> +     find public -type f -regextype posix-extended -iregex '.*\.(css|html|js|svg|ttf|txt)' | while read file; do

The extensions for compression are chosen based on mime-types:
https://github.com/NixOS/nixpkgs/blob/3c5319ad3aa51551182ac82ea17ab1c6b0f0df89/nixos/modules/services/web-servers/nginx/default.nix#L34-L67

From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitea/forgejo: create static gzip and brotli files
Date: Wed, 01 Mar 2023 10:40:21 +0000
Message-ID: <218171.rc1121501074@nixpkgs.nixlore.dev>
In-Reply-To: <218171.rc1121489065@nixpkgs.nixlore.dev>
References: <218171@nixpkgs.nixlore.dev> <218171.rc1121489065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218171#discussion_r1121501074
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitea/default.nix b/pkgs/applications/version-management/gitea/default.nix
> @@ -52,6 +53,12 @@ buildGoModule rec {
>    outputs = [ "out" "data" ];
>  
>    postInstall = ''
> +    # Create static gzip and brotli files
> +    find public -type f -regextype posix-extended -iregex '.*\.(css|html|js|svg|ttf|txt)' | while read file; do
> +      gzip -9 -n -c $file > $file.gz
> +      brotli --best -f $file -o $file.br
> +    done

Add option `withStatic`?

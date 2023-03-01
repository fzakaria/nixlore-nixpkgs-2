From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitea/forgejo: create static gzip and brotli files
Date: Wed, 01 Mar 2023 10:31:21 +0000
Message-ID: <218171.rc1121489065@nixpkgs.nixlore.dev>
In-Reply-To: <218171.patch.f01862e271ca@nixpkgs.nixlore.dev>
References: <218171@nixpkgs.nixlore.dev> <218171.patch.f01862e271ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218171#discussion_r1121489065
X-GitHub-Login: SuperSandro2000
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

This can take a good 5 minutes to run and if the settings in nginx are disabled it is a complete waste of time. Can we move this into passthru and make the gitea nixos module pick it, if one of the recommneded settings is on?

/cc @Ma27

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitea/forgejo: create static gzip and brotli files
Date: Sun, 05 Mar 2023 22:08:44 +0000
Message-ID: <218171.rc1125743068@nixpkgs.nixlore.dev>
In-Reply-To: <218171.rc1121489065@nixpkgs.nixlore.dev>
References: <218171@nixpkgs.nixlore.dev> <218171.rc1121489065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218171#discussion_r1125743068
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

I don't think this should be an option either because we don't need to recompile everything. It is an extra step that is good suited for passthru to extend the already built package but I didn't read the entire thread yet.

From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitea/forgejo: create static gzip and brotli files
Date: Sun, 05 Mar 2023 19:06:46 +0000
Message-ID: <218171.rc1125717400@nixpkgs.nixlore.dev>
In-Reply-To: <218171.rc1125710411@nixpkgs.nixlore.dev>
References: <218171@nixpkgs.nixlore.dev> <218171.rc1125710411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218171#discussion_r1125717400
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
> @@ -57,7 +58,13 @@ buildGoModule rec {
> [...]
>    ];
>  
> -  postInstall = ''
> +  postInstall = lib.optionalString withPreCompress ''
> +     # Create static gzip and brotli files
> +     find public -type f -regextype posix-extended -iregex '.*\.(css|html|js|svg|ttf|txt)' | while read file; do
> +       gzip -9 -n -c $file > $file.gz
> +       brotli --best -f $file -o $file.br

By default gzip deletes the source file.
I was recommended to add the `-n` option in one of the mastodon/peertube PRs. Now I can't find this place.

I'll change it to this one:
```
  gzip --best --keep $file
  brotli --best --keep $file
```

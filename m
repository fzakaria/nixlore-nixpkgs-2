From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitea/forgejo: create static gzip and brotli files
Date: Sun, 05 Mar 2023 19:37:28 +0000
Message-ID: <218171.rc1125721732@nixpkgs.nixlore.dev>
In-Reply-To: <218171.rc1125708348@nixpkgs.nixlore.dev>
References: <218171@nixpkgs.nixlore.dev> <218171.rc1125708348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218171#discussion_r1125721732
X-GitHub-Login: emilylange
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

Thanks for sharing!

I still lean towards dropping that allowlist, though.

Yes, the nixos module for nginx has that set of mime types configured, but users might extend that or use an entirely different web server such as Caddy, which can serve precompressed files as well.

@Ma27 what do you think?

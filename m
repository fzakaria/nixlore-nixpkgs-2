From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitea/forgejo: create static gzip and brotli files
Date: Sun, 05 Mar 2023 17:58:22 +0000
Message-ID: <218171.rc1125708348@nixpkgs.nixlore.dev>
In-Reply-To: <218171.patch.f01862e271ca@nixpkgs.nixlore.dev>
References: <218171@nixpkgs.nixlore.dev> <218171.patch.f01862e271ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218171#discussion_r1125708348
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

(non-blocking): It seems that the allowlist roughly halves the files to pre-compress, which in turn reduces the time spent.
But extensions like `.woff2` (font), `.properties` (no idea if they are actually used) and media formats (though arguable less compressible) are missing.
Not sure, but I think I, personally, would prefer dropping the allowlist altogether.

Can you share how you decided which extensions to compress? 
I would guess extensions that are mostly text-based and likely to be served?

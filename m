From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitea/forgejo: create static gzip and brotli files
Date: Sun, 05 Mar 2023 18:13:54 +0000
Message-ID: <218171.rc1125710411@nixpkgs.nixlore.dev>
In-Reply-To: <218171.patch.f01862e271ca@nixpkgs.nixlore.dev>
References: <218171@nixpkgs.nixlore.dev> <218171.patch.f01862e271ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218171#discussion_r1125710411
X-GitHub-Login: emilylange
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

Both `gzip` and `brotli` append their corresponding extensions (`.gz` and `.br`) by default.
Any particular reason you used `-n -c >` and `-f -o` instead?

Furthermore, both `gzip` and `brotli` provide the same `-<compression level int>` and `--best` flag.
Why did you go with `-9` (same as `--best`) for `gzip` but `--best` for `brotli`?

It could be simplified to
```suggestion
       gzip --best $file
       brotli --best $file
```

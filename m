From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: create static gzip and brotli files
Date: Mon, 03 Oct 2022 19:16:15 +0000
Message-ID: <191066.rc986137105@nixpkgs.nixlore.dev>
In-Reply-To: <191066.patch.06f1cdf56ce9@nixpkgs.nixlore.dev>
References: <191066@nixpkgs.nixlore.dev> <191066.patch.06f1cdf56ce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191066#discussion_r986137105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
> @@ -97,6 +98,12 @@ in stdenv.mkDerivation rec {
>      mkdir $out/client
>      mv ~/client/{dist,node_modules,package.json,yarn.lock} $out/client
>      mv ~/{config,scripts,support,CREDITS.md,FAQ.md,LICENSE,README.md,package.json,tsconfig.json,yarn.lock} $out
> +
> +    # Create static gzip and brotli files
> +    find $out/client/dist -type f -name "*.css" -o -type f -name "*.eot" -o -type f -name "*.html" -o -type f -name "*.js" -o -type f -name "*.json" -o -type f -name "*.svg" -o -type f -name "*.webmanifest" -o -type f -name "*.xlf" | while read file; do

```suggestion
    find $out/client/dist -type f -regextype posix-extended -iregex '.*\.(css|eot|html|js|json|svg|webmanifest|xlf)' | while read file; do
```

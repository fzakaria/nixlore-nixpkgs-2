From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: unstable-2023-01-17 -> unstable-2024-03-16
Date: Sun, 13 Aug 2023 16:11:24 +0000
Message-ID: <248456.rc1292818717@nixpkgs.nixlore.dev>
In-Reply-To: <248456.patch.4719f5d0f474@nixpkgs.nixlore.dev>
References: <248456@nixpkgs.nixlore.dev> <248456.patch.4719f5d0f474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248456#discussion_r1292818717
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -1,71 +1,109 @@
> [...]
> +    mkdir -p build/Caches
> +
> +    ln -s ${cldr-json} build/Caches/CLDR
> +
> +    cp -r ${unicode-character-database}/share/unicode build/Caches/UCD
> +    chmod +w build/Caches/UCD
> +    cp ${unicode-emoji}/share/unicode/emoji/emoji-test.txt build/Caches/UCD
> +    echo -n ${ucd_version} > build/Caches/UCD/version.txt

Can we get the versions from the packages? For example:

```suggestion
    echo -n ${unicode-emoji.version} > build/Caches/UCD/version.txt
```

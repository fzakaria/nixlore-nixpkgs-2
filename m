From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] super-tiny-icons: init at 2022-11-07
Date: Sat, 12 Nov 2022 17:12:08 +0000
Message-ID: <200066.rc1020784690@nixpkgs.nixlore.dev>
In-Reply-To: <200066.patch.b111623c4a56@nixpkgs.nixlore.dev>
References: <200066@nixpkgs.nixlore.dev> <200066.patch.b111623c4a56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200066#discussion_r1020784690
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/super-tiny-icons/default.nix b/pkgs/data/icons/super-tiny-icons/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/icons/SuperTinyIcons
> +    for icondir in $(find $src/images -type d); do
> +      cp -r $icondir $out/share/icons/SuperTinyIcons/
> +    done

In general I dislike having bash split the output of find.
Perhaps something like this?
```suggestion
    find $src/images -type d -exec cp -r {} $out/share/icons/SuperTinyIcons/ \;
```

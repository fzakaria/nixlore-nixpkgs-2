From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lv_img_conv: init at 0.4.0
Date: Sat, 14 Jan 2023 18:58:53 +0000
Message-ID: <204924.rc1070385298@nixpkgs.nixlore.dev>
In-Reply-To: <204924.patch.d945687cf606@nixpkgs.nixlore.dev>
References: <204924@nixpkgs.nixlore.dev> <204924.patch.d945687cf606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204924#discussion_r1070385298
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/lv_img_conv/default.nix b/pkgs/development/tools/lv_img_conv/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    pixman
> +    libpng
> +    libjpeg
> +    librsvg
> +    giflib
> +    cairo
> +    pango
> +    nodePackages.ts-node

`ts-node` isn't needed here (and in fact, this is a no-op), but CoreText.framework is for Darwin:
```suggestion
    darwin.apple_sdk.frameworks.CoreText
```

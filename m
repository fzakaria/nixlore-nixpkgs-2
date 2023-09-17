From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: add darwin support
Date: Sun, 17 Sep 2023 14:56:47 +0000
Message-ID: <254788.rc1328104173@nixpkgs.nixlore.dev>
In-Reply-To: <254788.patch.495afc107139@nixpkgs.nixlore.dev>
References: <254788@nixpkgs.nixlore.dev> <254788.patch.495afc107139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254788#discussion_r1328104173
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/freetube/default.nix b/pkgs/applications/video/freetube/default.nix
> @@ -46,6 +46,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://freetubeapp.io/";
>      license = licenses.agpl3Only;
>      maintainers = with maintainers; [ ryneeverett alyaeanyx ];
> -    platforms = [ "x86_64-linux" ];
> +    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];

```suggestion
    inherit (electron_22.meta) platforms;
```

Also works on `aarch64-linux`.

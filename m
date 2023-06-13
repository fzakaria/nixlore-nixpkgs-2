From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotatogram-desktop.tg_owt: unpin openssl_1_1
Date: Tue, 13 Jun 2023 15:06:00 +0000
Message-ID: <234359.rc1228293266@nixpkgs.nixlore.dev>
In-Reply-To: <234359.patch.d3defcfc3556@nixpkgs.nixlore.dev>
References: <234359@nixpkgs.nixlore.dev> <234359.patch.d3defcfc3556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234359#discussion_r1228293266
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/tg_owt.nix
> @@ -66,6 +88,9 @@ stdenv.mkDerivation {
>        --replace '"libGL.so.1"' '"${libGL}/lib/libGL.so.1"' \
>        --replace '"libgbm.so.1"' '"${mesa}/lib/libgbm.so.1"' \
>        --replace '"libdrm.so.2"' '"${libdrm}/lib/libdrm.so.2"'
> +
> +    rm -r src/third_party/libsrtp
> +    cp -r --no-preserve=mode ${libsrtp} $_

```suggestion
    cp -r --no-preserve=mode ${libsrtp} src/third_party/libsrtp
```

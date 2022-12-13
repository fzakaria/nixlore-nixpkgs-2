From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect: add xdg-utils build dependency
Date: Tue, 13 Dec 2022 16:27:37 +0000
Message-ID: <205543.rc1047403558@nixpkgs.nixlore.dev>
In-Reply-To: <205543.rc1047390233@nixpkgs.nixlore.dev>
References: <205543@nixpkgs.nixlore.dev> <205543.rc1047390233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205543#discussion_r1047403558
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect/common.nix b/pkgs/tools/networking/openconnect/common.nix
> @@ -32,7 +34,8 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ gmp libxml2 stoken zlib (if useOpenSSL then openssl else gnutls) ]
>      ++ lib.optional stdenv.isDarwin PCSC
> -    ++ lib.optional stdenv.isLinux p11-kit;
> +    ++ lib.optional stdenv.isLinux p11-kit
> +    ++ lib.optional (stdenv.isLinux && useDefaultExternalBrowser) xdg-utils;

`xdg-utils` is not normally something you would want on macOS since the macOS ecosystem does not follow FreeDesktopOrg practices. Also, I don't know of any utility on macOS that consumes `libopenconnect`. On Linux, both `NetworkManager-openconnect` and `plasma-nm` do. That said, it is possible to enable `DEFAULT_EXTERNAL_BROWSER` support using macOS utility `open` but there would be no way to test since there would be no application available that consumes this feature. The `openconnect` CLI does not consume this feature.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect: add xdg-utils build dependency
Date: Tue, 13 Dec 2022 16:18:55 +0000
Message-ID: <205543.rc1047390233@nixpkgs.nixlore.dev>
In-Reply-To: <205543.patch.10d6091d1078@nixpkgs.nixlore.dev>
References: <205543@nixpkgs.nixlore.dev> <205543.patch.10d6091d1078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205543#discussion_r1047390233
X-GitHub-Login: SuperSandro2000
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

Why only on linux?

This PR rebuilds a lot of packages which means we must target staging. Please follow the [contributing guide](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging) to not potentially ping a lot of people.

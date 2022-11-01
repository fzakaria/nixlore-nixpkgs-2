From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl_1_1: 1.1.1q -> 1.1.1s
Date: Tue, 01 Nov 2022 17:45:10 +0000
Message-ID: <199009.rc1010724899@nixpkgs.nixlore.dev>
In-Reply-To: <199009.patch.6aa0c5e9186d@nixpkgs.nixlore.dev>
References: <199009@nixpkgs.nixlore.dev> <199009.patch.6aa0c5e9186d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199009#discussion_r1010724899
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -221,8 +221,6 @@ in {
>        (if stdenv.hostPlatform.isDarwin
>         then ./use-etc-ssl-certs-darwin.patch
>         else ./use-etc-ssl-certs.patch)
> -    ] ++ lib.optionals (stdenv.isDarwin && (builtins.substring 5 5 version) < "m") [
> -      ./1.1/macos-yosemite-compat.patch

Nice! With this change, I believe the `rec` a few lines above can also be removed.

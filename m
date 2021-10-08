From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: support proxy
Date: Fri, 08 Oct 2021 14:21:03 +0000
Message-ID: <140746.rc725055112@nixpkgs.nixlore.dev>
In-Reply-To: <140746.rc724546246@nixpkgs.nixlore.dev>
References: <140746@nixpkgs.nixlore.dev> <140746.rc724546246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140746#discussion_r725055112
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opendht/default.nix b/pkgs/development/libraries/opendht/default.nix
> @@ -15,28 +35,44 @@ stdenv.mkDerivation rec {
> [...]
> +    ] ++ lib.optionals (enableProxyServer || enableProxyClient) [
> +      jsoncpp
> +      restinio
> +      http-parser
> +      openssl
> +      fmt
>      ] ++ lib.optionals stdenv.isDarwin [
>        darwin.apple_sdk.frameworks.Security

Got it. Thanks! Why this method is better?

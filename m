From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: support proxy
Date: Fri, 08 Oct 2021 14:06:52 +0000
Message-ID: <140746.rc725043527@nixpkgs.nixlore.dev>
In-Reply-To: <140746.rc724546246@nixpkgs.nixlore.dev>
References: <140746@nixpkgs.nixlore.dev> <140746.rc724546246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140746#discussion_r725043527
X-GitHub-Login: SuperSandro2000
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

You need to inherit Security in the top-level entry. You will find many examples in all-packages.nix on how to do that.

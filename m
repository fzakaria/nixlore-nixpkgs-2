From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] swift: bootstrap using system stdlib
Date: Sun, 22 Jan 2023 07:31:19 +0000
Message-ID: <211908.rc1083404142@nixpkgs.nixlore.dev>
In-Reply-To: <211908.rc1083382922@nixpkgs.nixlore.dev>
References: <211908@nixpkgs.nixlore.dev> <211908.rc1083382922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211908#discussion_r1083404142
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
> @@ -169,6 +170,21 @@ let
> [...]
> +  # stability, and have to provide the definitions for the system stdlib.
> +  appleSwiftCore = stdenv.mkDerivation {
> +    name = "apple-swift-core";
> +    dontUnpack = true;
> +
> +    installPhase = ''
> +      mkdir -p $out/lib/swift
> +      cp -r \

This is modelled after libs in `apple_sdk.nix`. I think the idea is that we try to avoid users having to download the full SDK.

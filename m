From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: fix build on aarch64-darwin
Date: Fri, 19 Nov 2021 17:15:49 +0000
Message-ID: <146579.rc753379779@nixpkgs.nixlore.dev>
In-Reply-To: <146579.rc752885205@nixpkgs.nixlore.dev>
References: <146579@nixpkgs.nixlore.dev> <146579.rc752885205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146579#discussion_r753379779
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -152,6 +152,8 @@ stdenv.mkDerivation rec {
>    ] ++ optionals stdenv.isDarwin [
>      libiconv
>      gmp
> +    darwin.apple_sdk.frameworks.Carbon
> +    darwin.apple_sdk.frameworks.AppKit

I generally prefer the "individual packages approach", as it makes overriding dependencies much easier.

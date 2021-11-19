From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: fix build on aarch64-darwin
Date: Fri, 19 Nov 2021 14:12:44 +0000
Message-ID: <146579.rc753222142@nixpkgs.nixlore.dev>
In-Reply-To: <146579.rc752885205@nixpkgs.nixlore.dev>
References: <146579@nixpkgs.nixlore.dev> <146579.rc752885205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146579#discussion_r753222142
X-GitHub-Login: flurie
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

Done, thanks. I have seen it done both ways, so I went with this one because the base darwin set was already being brought into scope, but I will prefer this method from now on.

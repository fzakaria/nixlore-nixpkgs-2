From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: fix build on aarch64-darwin
Date: Fri, 19 Nov 2021 06:09:47 +0000
Message-ID: <146579.rc752885205@nixpkgs.nixlore.dev>
In-Reply-To: <146579.patch.af4b47ecd7e7@nixpkgs.nixlore.dev>
References: <146579@nixpkgs.nixlore.dev> <146579.patch.af4b47ecd7e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146579#discussion_r752885205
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

generally we would say 
```suggestion
    Carbon
    AppKit
```

and do a `inherit (darwin.apple_sdk.frameworks) Carbon AppKit;` in `all-packages.nix`

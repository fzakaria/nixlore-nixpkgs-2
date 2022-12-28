From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsnes-hd: unbreak on x86_64-darwin
Date: Wed, 28 Dec 2022 15:25:33 +0000
Message-ID: <207925.rc1058423328@nixpkgs.nixlore.dev>
In-Reply-To: <207925.patch.76aaf902a52f@nixpkgs.nixlore.dev>
References: <207925@nixpkgs.nixlore.dev> <207925.patch.76aaf902a52f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207925#discussion_r1058423328
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2165,8 +2165,8 @@ with pkgs;
>  
>    ares = callPackage ../applications/emulators/bsnes/ares { };
>  
> -  bsnes-hd = callPackage ../applications/emulators/bsnes/bsnes-hd {
> -    inherit (darwin.apple_sdk.frameworks) Cocoa OpenAL;
> +  bsnes-hd = darwin.apple_sdk_11_0.callPackage ../applications/emulators/bsnes/bsnes-hd {
> +    inherit (darwin.apple_sdk_11_0.frameworks) Cocoa OpenAL;

Do that same "internalization" as in ares code.

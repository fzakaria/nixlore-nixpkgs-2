From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zola: fix build with rust 1.45
Date: Sun, 11 Jul 2021 00:33:08 +0000
Message-ID: <129852.rc667401595@nixpkgs.nixlore.dev>
In-Reply-To: <129852.patch.5d8f7a4a2b47@nixpkgs.nixlore.dev>
References: <129852@nixpkgs.nixlore.dev> <129852.patch.5d8f7a4a2b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129852#discussion_r667401595
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28320,6 +28320,7 @@ in
>  
>    zola = callPackage ../applications/misc/zola {
>      inherit (darwin.apple_sdk.frameworks) CoreServices;
> +    rustPlatform = rustPackages_1_45.rustPlatform;

How about adding a comment. Something like
`version 0.13.0 has The lexical_core 0.7.4 dependency that doesn't build with rust 1.53. This should be fixed in the next version`
Feel free to edit, as you please

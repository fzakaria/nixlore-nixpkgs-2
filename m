From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Easier avahi/geoclue/libsecret disabling
Date: Fri, 03 Dec 2021 20:40:28 +0000
Message-ID: <148257.rc762229172@nixpkgs.nixlore.dev>
In-Reply-To: <148257.rc761500805@nixpkgs.nixlore.dev>
References: <148257@nixpkgs.nixlore.dev> <148257.rc761500805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148257#discussion_r762229172
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
> @@ -40,7 +41,7 @@ mkYarnPackage rec {
>    nativeBuildInputs = [ makeWrapper ];
>  
>    seshat = callPackage ./seshat { inherit CoreServices; };
> -  keytar = callPackage ./keytar { inherit Security AppKit; };
> +  keytar = if useKeytar then (callPackage ./keytar { inherit Security AppKit; }) else null;

Huh, but `keytar` is turned into `$keytar` inside of the derivation scripts, how can nix know if it is used or not?

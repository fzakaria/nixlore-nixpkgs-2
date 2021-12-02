From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Easier avahi/geoclue/libsecret disabling
Date: Thu, 02 Dec 2021 22:05:27 +0000
Message-ID: <148257.rc761500805@nixpkgs.nixlore.dev>
In-Reply-To: <148257.patch.72957a2dc0c0@nixpkgs.nixlore.dev>
References: <148257@nixpkgs.nixlore.dev> <148257.patch.72957a2dc0c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148257#discussion_r761500805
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

I'm unsure if this is the appropriate method to do this.

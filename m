From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkit: disable gtkdocs when cross compiling
Date: Sun, 16 Jan 2022 21:54:53 +0000
Message-ID: <152704.rc785508328@nixpkgs.nixlore.dev>
In-Reply-To: <152704.patch.649a7d75b466@nixpkgs.nixlore.dev>
References: <152704@nixpkgs.nixlore.dev> <152704.patch.649a7d75b466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152704#discussion_r785508328
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/polkit/default.nix b/pkgs/development/libraries/polkit/default.nix
> @@ -25,6 +25,7 @@
>  , elogind
>  # needed until gobject-introspection does cross-compile (https://github.com/NixOS/nixpkgs/pull/88222)
>  , withIntrospection ? (stdenv.buildPlatform == stdenv.hostPlatform)
> +, withGtkDoc ? (stdenv.buildPlatform == stdenv.hostPlatform)

nit: might be worth adding a short comment about what fails (polkit-1-scan) for future reference.

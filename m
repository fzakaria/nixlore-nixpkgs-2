From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobject-introspection: enable building doctool
Date: Wed, 31 Aug 2022 04:13:39 +0000
Message-ID: <189054.rc959145559@nixpkgs.nixlore.dev>
In-Reply-To: <189054.rc959136735@nixpkgs.nixlore.dev>
References: <189054@nixpkgs.nixlore.dev> <189054.rc959136735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189054#discussion_r959145559
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
> @@ -27,6 +27,12 @@
>  # it may be worth thinking about using multiple derivation outputs
>  # In that case its about 6MB which could be separated
>  
> +let
> +  python = python3.withPackages (pp: [

It is a runtime dependency that is checked at build time:

https://gitlab.gnome.org/GNOME/gobject-introspection/-/blob/6a934c41190740b4e69bdeaae2e7b57bb5e33ac8/meson.build#L201-202

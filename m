From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsoup: support cross by disabling gobject-introspection and vala
Date: Tue, 18 May 2021 17:29:21 +0000
Message-ID: <123549.rc634606079@nixpkgs.nixlore.dev>
In-Reply-To: <123549.patch.38d700f6b893@nixpkgs.nixlore.dev>
References: <123549@nixpkgs.nixlore.dev> <123549.patch.38d700f6b893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123549#discussion_r634606079
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsoup/default.nix b/pkgs/development/libraries/libsoup/default.nix
> @@ -1,6 +1,24 @@
> [...]
> +, pkg-config
> +, gnome
> +, libsysprof-capture
> +, gnomeSupport ? true
> +, sqlite
> +, glib-networking
> +, gobject-introspection
> +, withIntrospection ? stdenv.buildPlatform == stdenv.targetPlatform

Oops, should be buildPlatform and hostPlatform, I think. Will fix that later.

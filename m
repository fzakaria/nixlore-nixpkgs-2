From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Sun, 05 Jun 2022 21:28:02 +0000
Message-ID: <176464.rc889739002@nixpkgs.nixlore.dev>
In-Reply-To: <176464.r996041938@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.r996041938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r889739002
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/json-glib/default.nix b/pkgs/development/libraries/json-glib/default.nix
> @@ -37,23 +64,29 @@ stdenv.mkDerivation rec {
>      pkg-config
>      gettext
>      glib
> +    gi-docgen
> +    libxslt
> +    (if (stdenv.buildPlatform == stdenv.hostPlatform) then gobject-introspection else gobject-introspection-wrapper)

If that is something universal we need everywhere we should move it into top-level or to the cross compile specific overlays.

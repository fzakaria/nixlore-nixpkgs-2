From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_3.38_=E2=86=92_40?=
Date: Tue, 27 Apr 2021 09:33:23 +0000
Message-ID: <117081.rc621038960@nixpkgs.nixlore.dev>
In-Reply-To: <117081.patch.941b15b00356@nixpkgs.nixlore.dev>
References: <117081@nixpkgs.nixlore.dev> <117081.patch.941b15b00356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117081#discussion_r621038960
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
> @@ -1,32 +1,58 @@
> [...]
> -  propagatedBuildInputs = [ glib gdk-pixbuf cairo ];
> +  nativeBuildInputs = [
> +    pkg-config
> +    rustc
> +    cargo
> +    vala
> +    gobject-introspection
> +  ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [

darwin shouldn't be used as an input.

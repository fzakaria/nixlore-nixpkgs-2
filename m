From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: use withPgtk option more
Date: Mon, 05 Sep 2022 23:37:38 +0000
Message-ID: <189929.rc963153446@nixpkgs.nixlore.dev>
In-Reply-To: <189929.patch.6d0e82f11aea@nixpkgs.nixlore.dev>
References: <189929@nixpkgs.nixlore.dev> <189929.patch.6d0e82f11aea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189929#discussion_r963153446
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -135,6 +136,7 @@ let emacs = stdenv.mkDerivation (lib.optionalAttrs nativeComp {
>      ++ lib.optionals (stdenv.isLinux && withX) [ m17n_lib libotf ]
>      ++ lib.optional (withX && withGTK2) gtk2-x11
>      ++ lib.optionals (withX && withGTK3) [ gtk3-x11 gsettings-desktop-schemas ]

I think we want to add `gsettings-desktop-schemas` based solely on `withGTK3`?

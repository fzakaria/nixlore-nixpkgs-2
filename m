From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnvidia-container: 1.5.0 -> 1.9.0
Date: Wed, 11 May 2022 16:59:40 +0000
Message-ID: <172336.rc870550473@nixpkgs.nixlore.dev>
In-Reply-To: <172336.patch.d86c60502691@nixpkgs.nixlore.dev>
References: <172336@nixpkgs.nixlore.dev> <172336.patch.d86c60502691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172336#discussion_r870550473
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/libnvidia-container/default.nix b/pkgs/applications/virtualization/libnvidia-container/default.nix
> @@ -56,27 +53,54 @@ stdenv.mkDerivation rec {
> [...]
>      popd
> +
> +    sed -i Makefile \
> +      -e 's#DESTDIR=\$(DEPS_DIR)#DESTDIR=""#g' \
> +      -e 's#\$(DEPS_DIR)\$#\$#g' \
> +      -e 's#all: shared static tools#all: shared tools#g' \
> +      -e '/$(INSTALL) -m 644 $(LIB_STATIC) $(DESTDIR)$(libdir)/d' \
> +      -e '/$(INSTALL) -m 755 $(libdir)\/$(LIBGO_SHARED) $(DESTDIR)$(libdir)/d'

Add a comment on why it's needed

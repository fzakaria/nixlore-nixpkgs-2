From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: fix static build
Date: Fri, 26 Nov 2021 12:52:20 +0000
Message-ID: <147429.rc757475750@nixpkgs.nixlore.dev>
In-Reply-To: <147429.rc757159520@nixpkgs.nixlore.dev>
References: <147429@nixpkgs.nixlore.dev> <147429.rc757159520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147429#discussion_r757475750
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
> @@ -32,15 +35,22 @@ stdenv.mkDerivation rec {
> [...]
> -      --replace 'install-localstatelibDATA:' 'disabled:' \
> +    substituteInPlace bus/Makefile.am \
> +      --replace 'install-data-hook:' 'disabled:'
> +    substituteInPlace tools/Makefile.am \
>        --replace 'install-data-local:' 'disabled:' \
>        --replace 'installcheck-local:' 'disabled:'
> -    substituteInPlace bus/Makefile.in \
> -      --replace '$(mkinstalldirs) $(DESTDIR)$(localstatedir)/run/dbus' ':'

Because this file is overriden by autoreconfHook so I must make the substituteInPlace on the template file itself (Makefile.am) rather than on the include file (Makefile.in).

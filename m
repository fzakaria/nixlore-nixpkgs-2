From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prusa-slicer: 2.5.2 -> 2.6.0
Date: Fri, 30 Jun 2023 19:03:53 +0000
Message-ID: <238921.rc1248200529@nixpkgs.nixlore.dev>
In-Reply-To: <238921.rc1246551034@nixpkgs.nixlore.dev>
References: <238921@nixpkgs.nixlore.dev> <238921.rc1246551034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238921#discussion_r1248200529
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
> @@ -21,33 +24,52 @@
> [...]
> -  wxGTK-prusa = wxGTK31.overrideAttrs (old: rec {
> +  wxGTK-prusa = wxGTK32.overrideAttrs (old: rec {
>      pname = "wxwidgets-prusa3d-patched";
> -    version = "3.1.4";
> +    version = "3.2.0";
> +    configureFlags = old.configureFlags ++ [ "--disable-glcanvasegl" ];
> +    preConfigure = old.preConfigure + ''
> +    sed -ie 's@^\t\(monodll_msw_secretstore\|monolib_msw_secretstore\|basedll_msw_secretstore\|coredll_dark_mode\|monodll_dark_mode\|monolib_dark_mode\|baselib_msw_secretstore\|corelib_dark_mode\)\.o$@\t\1.o \\@' Makefile.in

I've pulled the patch out.

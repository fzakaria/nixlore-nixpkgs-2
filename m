From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: fix static build
Date: Fri, 26 Nov 2021 15:52:51 +0000
Message-ID: <147429.rc757596939@nixpkgs.nixlore.dev>
In-Reply-To: <147429.rc757592184@nixpkgs.nixlore.dev>
References: <147429@nixpkgs.nixlore.dev> <147429.rc757592184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147429#discussion_r757596939
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
> @@ -32,14 +35,24 @@ stdenv.mkDerivation rec {
> [...]
> +        url = "https://gitlab.freedesktop.org/dbus/dbus/-/commit/6bfaea0707ba1a7788c4b6d30c18fb094f3a1dd4.patch";
> +        sha256 = "1d8ay55n2ksw5faqx3hsdpfni3xl3gq9hnjl65073xcfnx67x8d2";
> +      });
>  
>    postPatch = ''
> -    substituteInPlace tools/Makefile.in \
> -      --replace 'install-localstatelibDATA:' 'disabled:' \
> +    substituteInPlace bus/Makefile.am \

The disabling of install-localstatelibDATA in tools/Makefile.in was useless, is it fixed now ?

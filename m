From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: fix static build
Date: Fri, 26 Nov 2021 17:41:42 +0000
Message-ID: <147429.rc757643519@nixpkgs.nixlore.dev>
In-Reply-To: <147429.rc757635185@nixpkgs.nixlore.dev>
References: <147429@nixpkgs.nixlore.dev> <147429.rc757635185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147429#discussion_r757643519
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
> @@ -32,15 +35,23 @@ stdenv.mkDerivation rec {
> [...]
> +        sha256 = "1d8ay55n2ksw5faqx3hsdpfni3xl3gq9hnjl65073xcfnx67x8d2";
> +      })];
>  
>    postPatch = ''
> -    substituteInPlace tools/Makefile.in \
> -      --replace 'install-localstatelibDATA:' 'disabled:' \
> +    substituteInPlace bus/Makefile.am \
> +      --replace 'install-data-hook:' 'disabled:'

Fixed, sorry.

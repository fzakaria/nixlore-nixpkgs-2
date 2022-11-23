From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyodialog: 8.1601 -> 9.2-20220928
Date: Wed, 23 Nov 2022 00:07:13 +0000
Message-ID: <201248.rc1029925879@nixpkgs.nixlore.dev>
In-Reply-To: <201248.rc1029884793@nixpkgs.nixlore.dev>
References: <201248@nixpkgs.nixlore.dev> <201248.rc1029884793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201248#discussion_r1029925879
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/kyodialog/default.nix b/pkgs/misc/cups/drivers/kyodialog/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +  buildInputs = [ cups ] ++ lib.optionals withQtGui [ qt5.qtbase ];
> +
> +  # For lib/cups/filter/kyofilter_pre_H.
> +  # The source already contains a copy of pypdf3, but we use the Nix package
> +  propagatedBuildInputs = with python3Packages; [ reportlab pypdf3 setuptools ];
> +
> +  installPhase = let
> +      ver_maj_min = builtins.concatStringsSep "." (lib.lists.take 2 (builtins.splitVersion version));

Since `ver_maj_min` == `kyodialog_version`, I'm only using the latter now. I could rename `kyodialog_version` to `ver_maj_min` or `majorMinor` (shorter).

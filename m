From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.weasyprint: fix failing build
Date: Tue, 13 Apr 2021 15:29:02 +0000
Message-ID: <119270.rc612554007@nixpkgs.nixlore.dev>
In-Reply-To: <119270.patch.902bef491bf3@nixpkgs.nixlore.dev>
References: <119270@nixpkgs.nixlore.dev> <119270.patch.902bef491bf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119270#discussion_r612554007
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
> @@ -43,9 +43,15 @@ buildPythonPackage rec {
>  
>    FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
>  
> -  propagatedBuildInputs = [ cairosvg pyphen cffi cssselect lxml html5lib tinycss pygobject2 ];
> +  propagatedBuildInputs = [ cairosvg pyphen cffi cssselect lxml html5lib tinycss ];
>  
> +  # pango patch can be removed after next release of weasyprint, see:
> +  # https://github.com/Kozea/WeasyPrint/issues/1333#issuecomment-818062970

Bonus points: Move this just above `fetchpatch`, as that makes it clearer, that this is the "pango patch".

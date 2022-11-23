From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyodialog: 8.1601 -> 9.2-20220928
Date: Wed, 23 Nov 2022 01:16:12 +0000
Message-ID: <201248.rc1029950297@nixpkgs.nixlore.dev>
In-Reply-To: <201248.rc1029885782@nixpkgs.nixlore.dev>
References: <201248@nixpkgs.nixlore.dev> <201248.rc1029885782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201248#discussion_r1029950297
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/kyodialog/default.nix b/pkgs/misc/cups/drivers/kyodialog/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    install -Dm444 usr/share/applications/kyodialog${ver_maj_min}.desktop $out/share/applications/kyodialog${ver_maj_min}.desktop
> +    substituteInPlace $out/share/applications/kyodialog${ver_maj_min}.desktop \
> +      --replace Exec=\"/usr/bin/kyodialog${ver_maj_min}\" Exec=\"$out/bin/kyodialog${ver_maj_min}\" \
> +      --replace Icon=/usr/share/kyocera/appicon_H.png Icon=$out/share/${pname}/icons/appicon_H.png
> +  '';
> +  # Not installed:
> +  #
> +  # usr/bin/knmd

It seems to be [Kyocera Net Manager](https://www.kyoceradocumentsolutions.us/content/download-center-americas/us/documents/brochures-and-specs/Kyocera_Net_Manager_Datasheet_pdf.download.pdf).

> KNM is a secure, server-based web-accessed solution for Kyocera MFPs and printers that offers a simple and organized system to allow secure print, user management, job tracking and accounting, report creation, and more.

I don't think it is necessary.

From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Sun, 04 Dec 2022 14:40:43 +0000
Message-ID: <182360.rc1038982028@nixpkgs.nixlore.dev>
In-Reply-To: <182360.rc1038210487@nixpkgs.nixlore.dev>
References: <182360@nixpkgs.nixlore.dev> <182360.rc1038210487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360#discussion_r1038982028
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/cups-pdf-to-pdf/default.nix b/pkgs/misc/cups/drivers/cups-pdf-to-pdf/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    sed -r 's|(gscall, size, ")cp |\1${coreutils}/bin/cp |' cups-pdf.c -i
> +  '';
> +
> +  # gcc command line is taken from original cups-pdf's README file
> +  # https://fossies.org/linux/cups-pdf/README
> +  buildPhase = ''
> +    runHook preBuild
> +    gcc -O9 -s cups-pdf.c -o cups-pdf -lcups

According to OfBorg, this works on Darwin: https://logs.nix.ci/?key=nixos/nixpkgs.182360&attempt_id=e17af287-4a25-4e81-bc11-09cf5d8e3f13

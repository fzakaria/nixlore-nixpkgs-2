From: "JensAc" <JensAc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcpj315w{lpr, -cupswrapper}: init at 1.1.3
Date: Sun, 04 Dec 2022 11:58:38 +0000
Message-ID: <162871.rc1038957854@nixpkgs.nixlore.dev>
In-Reply-To: <162871.rc1038751771@nixpkgs.nixlore.dev>
References: <162871@nixpkgs.nixlore.dev> <162871.rc1038751771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162871#discussion_r1038957854
X-GitHub-Login: JensAc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/brother/dcpj315w/default.nix b/pkgs/misc/cups/drivers/brother/dcpj315w/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +    unpackPhase = "dpkg-deb -x $src $out";
> +
> +    installPhase = ''
> +      substituteInPlace $out/opt/brother/Printers/${model}/lpd/filter${model} \
> +      --replace /opt "$out/opt"
> +
> +      substituteInPlace $out/opt/brother/Printers/${model}/inf/brdcpj315wrc \
> +      --replace "Letter" "A4"

If I remember well, the printer was always printing letter formarts even if A4 was selected. This lead to a shift of the printed area on the A4 page. As I only print A4, this did the trick for me. However, I don't know whether a print on letter would work fine with this setup.

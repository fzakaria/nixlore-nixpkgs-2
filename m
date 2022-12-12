From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcpj315w{lpr, -cupswrapper}: init at 1.1.3
Date: Mon, 12 Dec 2022 07:05:07 +0000
Message-ID: <162871.rc1045464940@nixpkgs.nixlore.dev>
In-Reply-To: <162871.rc1038751771@nixpkgs.nixlore.dev>
References: <162871@nixpkgs.nixlore.dev> <162871.rc1038751771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162871#discussion_r1045464940
X-GitHub-Login: urandom2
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

yeah, we likely need more users with hardware to confirm anything for sure. I will defer to your judgement on what packages to expose, but I would be keen to keep a "default version" of this driver around, even if you are not using it. (feel free to fix things up and I will throw you a review.)

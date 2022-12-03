From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcpj315w{lpr, -cupswrapper}: init at 1.1.3
Date: Sat, 03 Dec 2022 08:56:29 +0000
Message-ID: <162871.rc1038751771@nixpkgs.nixlore.dev>
In-Reply-To: <162871.patch.bf93d98e9e94@nixpkgs.nixlore.dev>
References: <162871@nixpkgs.nixlore.dev> <162871.patch.bf93d98e9e94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162871#discussion_r1038751771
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

is this broken or a nix specific fix, or you prefer the default for something is A4?

EDIT: not opposed, just trying to understand what this change does, since users may be confused that this works differently on nix than apt, etc.

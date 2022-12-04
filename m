From: "JensAc" <JensAc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcpj315w{lpr, -cupswrapper}: init at 1.1.3
Date: Sun, 04 Dec 2022 13:32:32 +0000
Message-ID: <162871.rc1038971504@nixpkgs.nixlore.dev>
In-Reply-To: <162871.rc1038751771@nixpkgs.nixlore.dev>
References: <162871@nixpkgs.nixlore.dev> <162871.rc1038751771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162871#discussion_r1038971504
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

I don't know whether fixing this upstream is realistic. Actually, I cannot even test this, as I am lacking letter format paper. It would be great, if someone from the community could verify the behavior I observed for A4, and also check what happens when you actually print on letter. However, I don't know who else owns a dcpj 315

For me overriding seams plausible. If the driver is installed by others they might open up issues and then these could be investigated as a community effort. What do you think?

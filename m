From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-hll2375dw: init at 4.0.0-1
Date: Sun, 18 Dec 2022 16:27:50 +0000
Message-ID: <204306.rc1051629305@nixpkgs.nixlore.dev>
In-Reply-To: <204306.patch.101ff384acf6@nixpkgs.nixlore.dev>
References: <204306@nixpkgs.nixlore.dev> <204306.patch.101ff384acf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204306#discussion_r1051629305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/brother/hll2375dw/default.nix b/pkgs/misc/cups/drivers/brother/hll2375dw/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +  buildInputs = [ perl ];
> +
> +  src = fetchurl {
> +    url = "download.brother.com/welcome/dlf103535//hll2375dwpdrv-${version}.i386.deb";
> +    hash = "sha256-N5VCBZLFrfw29QjjzlSvQ12urvyaf7ez/RJ08UwqHdk=";
> +  };
> +
> +  unpackPhase = "dpkg-deb -x $src .";

would be nicer to use unpackCmd

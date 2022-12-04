From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcpj315w{lpr, -cupswrapper}: init at 1.1.3
Date: Sun, 04 Dec 2022 12:27:03 +0000
Message-ID: <162871.rc1038962098@nixpkgs.nixlore.dev>
In-Reply-To: <162871.rc1038751771@nixpkgs.nixlore.dev>
References: <162871@nixpkgs.nixlore.dev> <162871.rc1038751771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162871#discussion_r1038962098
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

I am sympathetic to the fact that you need this for your use of the driver, but I am concerned about changing the default behaviour if it only fixes a subset of users (and breaks the rest).

if you can patch the bug, that would be optimal, or at least submit that upstream, assuming brother takes feedback.

otherwise, we should probably expose an attr for controlling this so that we can have a mirror package or you can override things yourself:
```nix
# dcpj315w/default.nix
{ size ? "Letter"
, lib
```
```nix
# all-packages.nix
dcpj315w-lpr = callPackage ../path/to/dcpj315w/default.nix {}; 
dcpj315w-a4-lpr = callPackage ../path/to/dcpj315w/default.nix { size = "A4" }; 
```
```nix
# configuration.nix
dcpj315w-lpr.override { size = "A4"; }
```

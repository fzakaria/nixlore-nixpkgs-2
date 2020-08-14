From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odafileconverter: init at 21.7.0.0
Date: Fri, 14 Aug 2020 08:56:06 +0000
Message-ID: <95392.rc470499356@nixpkgs.nixlore.dev>
In-Reply-To: <95392.r467415854@nixpkgs.nixlore.dev>
References: <95392@nixpkgs.nixlore.dev> <95392.r467415854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95392#discussion_r470499356
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/odaconverter/default.nix b/pkgs/applications/graphics/odaconverter/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +let
> +version = "21.7.0.0";
> +rpath = "$ORIGIN:${lib.makeLibraryPath [ stdenv.cc.cc qtbase ]}";
> +
> +in mkDerivation {
> +  pname = "oda-converter";
> +  inherit version;

Please add a `name` attribute, such as:
```
name = "${pname}-${version}";
```

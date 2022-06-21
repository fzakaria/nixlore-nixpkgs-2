From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geoserver: init at 2.21.0
Date: Tue, 21 Jun 2022 08:05:48 +0000
Message-ID: <178376.rc902288303@nixpkgs.nixlore.dev>
In-Reply-To: <178376.rc902145770@nixpkgs.nixlore.dev>
References: <178376@nixpkgs.nixlore.dev> <178376.rc902145770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178376#discussion_r902288303
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/geospatial/geoserver/default.nix b/pkgs/servers/geospatial/geoserver/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/geoserver/GeoServer/${version}/geoserver-${version}-bin.zip";
> +    sha256 = "sha256-UCr22Ffhnux6eA0w5qoaf5Hvuypsl/FGpK+emi8G0Mc=";
> +  };
> +
> +  sourceRoot = ".";
> +  nativeBuildInputs = [ unzip makeWrapper ];

It's needed for unpacking, otherwise:
```
geoserver> do not know how to unpack source archive /nix/store/f9k2xn91f4zp6a7hsmr2kxpip57jk02v-geoserver-2.21.0-bin.zip
```

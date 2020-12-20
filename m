From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapyaudio: init at 0.1.1
Date: Sun, 20 Dec 2020 22:47:20 +0000
Message-ID: <107288.rc546447481@nixpkgs.nixlore.dev>
In-Reply-To: <107288.patch.3c233e2692c1@nixpkgs.nixlore.dev>
References: <107288@nixpkgs.nixlore.dev> <107288.patch.3c233e2692c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107288#discussion_r546447481
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/soapyaudio/default.nix b/pkgs/applications/radio/soapyaudio/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "soapy-audio-${version}";
> +    sha256 = "0minlsc1lvmqm20vn5hb4im7pz8qwklfy7sbr2xr73xkrbqdahc0";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +  buildInputs = [ hamlib rtaudio alsaLib libpulseaudio libjack2 libusb1 soapysdr ];
> +
> +  cmakeFlags = [ "-DSoapySDR_DIR=${soapysdr}/share/cmake/SoapySDR/" "-DUSE_HAMLIB=ON" ];

```suggestion
  cmakeFlags = [
    "-DSoapySDR_DIR=${soapysdr}/share/cmake/SoapySDR/"
    "-DUSE_HAMLIB=ON"
  ];
```

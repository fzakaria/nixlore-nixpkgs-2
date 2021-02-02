From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rt{audio,midi}: refactor
Date: Tue, 02 Feb 2021 09:06:45 +0000
Message-ID: <111621.rc568433028@nixpkgs.nixlore.dev>
In-Reply-To: <111621.patch.d8262fc7fb3f@nixpkgs.nixlore.dev>
References: <111621@nixpkgs.nixlore.dev> <111621.patch.d8262fc7fb3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111621#discussion_r568433028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/rtmidi/default.nix b/pkgs/development/libraries/audio/rtmidi/default.nix
> @@ -11,21 +26,46 @@ stdenv.mkDerivation rec {
> [...]
> +    (
> +      fetchpatch {
> +        name = "RtMidi-Add-prefix-define-for-pkgconfig.patch";
> +        url = "https://github.com/thestk/rtmidi/pull/230/commits/7a32e23e3f6cb43c0d2d58443ce205d438e76f44.patch";
> +        sha256 = "06im8mb05wah6bnkadw2gpkhmilxb8p84pxqr50b205cchpq304w";
> +      }
> +    )
> +  ];

```suggestion
    (fetchpatch {
      name = "RtMidi-Fix-JACK_HAS_PORT_RENAME-define.patch";
      url = "https://github.com/thestk/rtmidi/pull/230/commits/768a30a61b60240b66cc2d43bc27a544ff9f1622.patch";
      sha256 = "1sym4f7nb2qyyxfhi1l0xsm2hfh6gddn81y36qvfq4mcs33vvid0";
      })
    (fetchpatch {
      name = "RtMidi-Add-prefix-define-for-pkgconfig.patch";
      url = "https://github.com/thestk/rtmidi/pull/230/commits/7a32e23e3f6cb43c0d2d58443ce205d438e76f44.patch";
      sha256 = "06im8mb05wah6bnkadw2gpkhmilxb8p84pxqr50b205cchpq304w";
    })
  ];
```

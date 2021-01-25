From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yuzu-mainline: 482 -> 517 && yuzu-ea: init at 1377
Date: Mon, 25 Jan 2021 21:43:43 +0000
Message-ID: <110810.rc564063685@nixpkgs.nixlore.dev>
In-Reply-To: <110810.patch.44f4a61fc762@nixpkgs.nixlore.dev>
References: <110810@nixpkgs.nixlore.dev> <110810.patch.44f4a61fc762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110810#discussion_r564063685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/yuzu/base.nix b/pkgs/misc/emulators/yuzu/base.nix
> @@ -0,0 +1,66 @@
> [...]
> +, libusb1
> +, ffmpeg
> +}:
> +
> +stdenv.mkDerivation rec {
> +  inherit pname version src;
> +
> +  nativeBuildInputs = [ cmake pkgconfig wrapQtAppsHook ];

```suggestion
  nativeBuildInputs = [ cmake pkg-config wrapQtAppsHook ];
```

pkgconfig is deprecated and now causes an eval error.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indlib: 1.8.9 -> 1.9.0
Date: Fri, 23 Apr 2021 22:59:23 +0000
Message-ID: <120459.rc619533402@nixpkgs.nixlore.dev>
In-Reply-To: <120459.patch.14db724f1fea@nixpkgs.nixlore.dev>
References: <120459@nixpkgs.nixlore.dev> <120459.patch.14db724f1fea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120459#discussion_r619533402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
> @@ -18,39 +17,51 @@
> [...]
> +    firmware
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace indi-qsi/CMakeLists.txt --replace "/lib/udev/rules.d" "lib/udev/rules.d"
> +    substituteInPlace indi-armadillo-platypus/CMakeLists.txt --replace "/lib/udev/rules.d" "lib/udev/rules.d"
> +    substituteInPlace indi-dsi/CMakeLists.txt --replace "/etc/udev/rules.d" "lib/udev/rules.d"
> +    substituteInPlace indi-dsi/CMakeLists.txt --replace "/lib/firmware" "lib/firmware"

```suggestion
    substituteInPlace indi-dsi/CMakeLists.txt \
      --replace "/etc/udev/rules.d" "lib/udev/rules.d" \
      --replace "/lib/firmware" "lib/firmware"
```

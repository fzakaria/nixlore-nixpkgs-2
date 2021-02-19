From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane-backends: 1.0.30 -> 1.0.32
Date: Fri, 19 Feb 2021 18:25:00 +0000
Message-ID: <113707.rc579386696@nixpkgs.nixlore.dev>
In-Reply-To: <113707.patch.c20cd1834f67@nixpkgs.nixlore.dev>
References: <113707@nixpkgs.nixlore.dev> <113707.patch.c20cd1834f67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113707#discussion_r579386696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/backends/default.nix b/pkgs/applications/graphics/sane/backends/default.nix
> @@ -1,10 +1,102 @@
> [...]
> +    ./tools/sane-desc -m udev > $out/etc/udev/rules.d/49-libsane.rules || \
> +    cp tools/udev/libsane.rules $out/etc/udev/rules.d/49-libsane.rules
> +    # the created 49-libsane references /bin/sh
> +    substituteInPlace $out/etc/udev/rules.d/49-libsane.rules \
> +      --replace "RUN+=\"/bin/sh" "RUN+=\"${stdenv.shell}"
> +
> +    substituteInPlace $out/lib/libsane.la \
> +      --replace "-ljpeg" "-L${libjpeg.out}/lib -ljpeg"

```suggestion
      --replace "-ljpeg" "-L${lib.getLib libjpeg}/lib -ljpeg"
```

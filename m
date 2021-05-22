From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surge: 1.8.1 -> 1.9.0
Date: Sat, 22 May 2021 20:40:00 +0000
Message-ID: <123937.rc637448409@nixpkgs.nixlore.dev>
In-Reply-To: <123937.rc637412171@nixpkgs.nixlore.dev>
References: <123937@nixpkgs.nixlore.dev> <123937.rc637412171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123937#discussion_r637448409
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/surge/default.nix b/pkgs/applications/audio/surge/default.nix
> @@ -1,41 +1,46 @@
> [...]
> +
>    installPhase = ''
> -    mkdir -p $out/lib/lv2 $out/lib/vst3 $out/share/surge
> -    cp -r surge_products/Surge.lv2 $out/lib/lv2/
> -    cp -r surge_products/Surge.vst3 $out/lib/vst3/
> -    cp -r ../resources/data/* $out/share/surge/
> +    cd ..
> +    cmake --build build --config Release --target install-everything-global

There is no install target:
```
installing
install flags: SHELL=/nix/store/75d0ra57gdcsmgqrrx42lrpvx97bvynb-bash-4.4-p23/bin/bash gsettingsschemadir=/nix/store/2qh38kp936vlb6pwrl2kba0q1gpc3091-surge-1.9.0/share/gsettings-schemas/surge-1.9.0/glib-2.0/schemas/ install
make: *** No rule to make target 'install'.  Stop.
builder for '/nix/store/dbvbz9li4180xlhjvz2j0vwkdxcczycx-surge-1.9.0.drv' failed with exit code 2
```

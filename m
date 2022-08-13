From: "ADKaster" <ADKaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Sat, 13 Aug 2022 19:50:43 +0000
Message-ID: <186484.rc945183797@nixpkgs.nixlore.dev>
In-Reply-To: <186484.r1071992544@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev> <186484.r1071992544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#discussion_r945183797
X-GitHub-Login: ADKaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/serenity/bootstrap-build/default.nix b/pkgs/os-specific/serenity/bootstrap-build/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +      -DENABLE_PNP_IDS_DOWNLOAD=ON \
> +      -DENABLE_PCI_IDS_DOWNLOAD=OFF \
> +      -DENABLE_USB_IDS_DOWNLOAD=OFF
> +
> +    install -D ${tzdb} Build/${serenity_arch}/TZDB/tzdb.tar.gz
> +    echo -n ${tzdb_version} > Build/${serenity_arch}/TZDB/version.txt
> +    install -D ${tzdb} Build/lagom/TZDB/tzdb.tar.gz
> +    echo -n ${tzdb_version} > Build/lagom/TZDB/version.txt

The fact these are required to be in both the lagom and serenity build directories feels like a bug in the Superbuild CMakeLists.txt to me.

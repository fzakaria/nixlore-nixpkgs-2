From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Mon, 15 Aug 2022 08:26:11 +0000
Message-ID: <186484.rc945520001@nixpkgs.nixlore.dev>
In-Reply-To: <186484.rc945183797@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev> <186484.rc945183797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#discussion_r945520001
X-GitHub-Login: emilytrau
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

Cheers! I've put in a PR to fix this https://github.com/SerenityOS/serenity/pull/14870

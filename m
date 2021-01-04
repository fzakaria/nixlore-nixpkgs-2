From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 04 Jan 2021 06:54:53 +0000
Message-ID: <108366.rc551142979@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.9b64e565fae2@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.9b64e565fae2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r551142979
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/ubuntu-ui-toolkit/default.nix b/pkgs/desktops/lomiri/ubuntu-ui-toolkit/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    for pcFile in Ubuntu{Gestures,Metrics,Toolkit}.pc; do
> +      substituteInPlace $out/lib/pkgconfig/$pcFile \
> +        --replace "prefix=${if (lib.versions.majorMinor qtbase.version) == "5.12" then qtbase.out else qtbase.dev}" "prefix=$out" \
> +        --replace "libdir=${qtbase.out}" 'libdir=''\${prefix}' \
> +        --replace "includedir=${qtbase.dev}" 'includedir=''\${prefix}'
> +    done
> +  '';
> +}

Missing meta.

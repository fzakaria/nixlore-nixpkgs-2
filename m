From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane-backends: 1.0.30 -> 1.0.32
Date: Fri, 19 Feb 2021 18:23:18 +0000
Message-ID: <113707.rc579385695@nixpkgs.nixlore.dev>
In-Reply-To: <113707.patch.c20cd1834f67@nixpkgs.nixlore.dev>
References: <113707@nixpkgs.nixlore.dev> <113707.patch.c20cd1834f67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113707#discussion_r579385695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/backends/default.nix b/pkgs/applications/graphics/sane/backends/default.nix
> @@ -1,10 +1,102 @@
> [...]
>  
> -callPackage ./generic.nix (args // rec {
> -  version = "1.0.30";
> +# List of { src name backend } attibute sets - see installFirmware below:
> +, extraFirmware ? []
> +
> +# For backwards compatibility with older setups; use extraFirmware instead:
> +, gt68xxFirmware ? null, snapscanFirmware ? null

Should we add an assert to remove those?

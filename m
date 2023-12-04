From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-remapper: 1.5.0 -> 2.0.1
Date: Mon, 04 Dec 2023 01:04:07 +0000
Message-ID: <249777.rc1413271729@nixpkgs.nixlore.dev>
In-Reply-To: <249777.patch.135690307d28@nixpkgs.nixlore.dev>
References: <249777@nixpkgs.nixlore.dev> <249777.patch.135690307d28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249777#discussion_r1413271729
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/input-remapper/default.nix b/pkgs/tools/inputmethods/input-remapper/default.nix
> @@ -33,21 +33,21 @@
> [...]
> +    hash = "sha256-rwlVGF/cWSv6Bsvhrs6nMDQ8avYT80aasrhWyQv55/A=";
>    };
>  
>    postPatch = ''
>      # fix FHS paths
>      substituteInPlace inputremapper/configs/data.py \
> -      --replace "/usr/share/input-remapper"  "$out/usr/share/input-remapper"
> +      --replace "/usr/share"  "$out/usr/share"

Why is it `$out/usr/share` instead of `$out/share`?

Just notice this when resolving merge conflicts for #271387.

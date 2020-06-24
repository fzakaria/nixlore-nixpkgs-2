From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.03] curl: 7.68.0 -> 7.70.0; apply patches for CVE-2020-8169 and CVE-2020-8177
Date: Wed, 24 Jun 2020 15:16:07 +0000
Message-ID: <91408.rc444972111@nixpkgs.nixlore.dev>
In-Reply-To: <91408.rc444967027@nixpkgs.nixlore.dev>
References: <91408@nixpkgs.nixlore.dev> <91408.rc444967027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91408#discussion_r444972111
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -28,16 +28,32 @@ assert brotliSupport -> brotli != null;
> [...]
> +      "https://curl.haxx.se/download/${pname}-${version}.tar.bz2"
> +      "https://github.com/curl/curl/releases/download/${lib.replaceStrings ["."] ["_"] pname}-${version}/${pname}-${version}.tar.bz2"
>      ];
> -    sha256 = "1fgf4f33wj25jk6lkpxmrvmfnnxvc66z3k3561rxr8nngn8m8zr0";
> +    sha256 = "1l19b2xmzwjl2fqlbv46kwlz1823miaxczyx2a5lz8k7mmigw2x5";
>    };
>  
> +  patches = [

Wondering if that is relevant for 20.03 though. Wouldn't hurt us I guess.

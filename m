From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.03] curl: 7.68.0 -> 7.70.0; apply patches for CVE-2020-8169 and CVE-2020-8177
Date: Wed, 24 Jun 2020 15:09:14 +0000
Message-ID: <91408.rc444967027@nixpkgs.nixlore.dev>
In-Reply-To: <91408.patch.039c3c9ea7f1@nixpkgs.nixlore.dev>
References: <91408@nixpkgs.nixlore.dev> <91408.patch.039c3c9ea7f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91408#discussion_r444967027
X-GitHub-Login: picnoir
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

Maybe we could add a comment stating those two patches should be removed when bumping to `7.71.0`. (I forgot to add it as well in my previous pr...)

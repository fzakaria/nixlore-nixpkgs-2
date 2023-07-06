From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmtk: 3.3.1 -> 3.3.2; fix darwin build
Date: Thu, 06 Jul 2023 15:24:06 +0000
Message-ID: <236810.rc1254597578@nixpkgs.nixlore.dev>
In-Reply-To: <236810.rc1254351917@nixpkgs.nixlore.dev>
References: <236810@nixpkgs.nixlore.dev> <236810.rc1254351917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236810#discussion_r1254597578
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/cmtk/default.nix b/pkgs/applications/science/biology/cmtk/default.nix
> @@ -1,31 +1,50 @@
> [...]
> -    url = "https://www.nitrc.org/frs/download.php/8198/CMTK-${version}-Source.tar.gz//?i_agree=1&download_now=1";
> -    sha256 = "1nmsga9m7vcc4y4a6zl53ra3mwlgjwdgsq1j291awkn7zr1az6qs";
> +    url = "https://www.nitrc.org/frs/download.php/13188/CMTK-${finalAttrs.version}-Source.tar.gz//?i_agree=1&download_now=1";
> +    hash = "sha256-iE164NCOSOypZLLZfZy9RTyrS+YnY9ECqfb4QhlsMS4=";
>    };
>  
> +  patches = [
> +    ./replace-finite-with-isfinite.patch

Thanks for your suggestion.
I had given up on using `substituteInPlace` because it was difficult here, but `-Dinfinite=isinfinite` worked fine.

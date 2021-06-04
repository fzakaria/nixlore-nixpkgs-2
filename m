From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cinnamon bulky
Date: Fri, 04 Jun 2021 08:16:58 +0000
Message-ID: <125619.rc645382570@nixpkgs.nixlore.dev>
In-Reply-To: <125619.patch.2a85a9835b72@nixpkgs.nixlore.dev>
References: <125619@nixpkgs.nixlore.dev> <125619.patch.2a85a9835b72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125619#discussion_r645382570
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/common-licenses/default.nix b/pkgs/data/misc/common-licenses/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    url = "http://deb.debian.org/debian/pool/main/b/base-files/base-files_${version}.tar.xz";
> +    sha256 = "1i3hgd9vs14k819k441iibcgmi2zavnpqbnppyn2cz70kd830nbm";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share
> +    cp -r licenses $out/share/common-licenses
> +    cat debian/base-files.links | grep common-licenses | sed "s|usr|$out|g" | sed "s|^|ln -s |g" | sh -x

```suggestion
    cat debian/base-files.links | grep common-licenses | sed -e "s|usr|$out|g" -e "s|^|ln -s |g" | bash -x
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] repseek: init at 9Sep2014
Date: Tue, 30 Nov 2021 16:11:00 +0000
Message-ID: <148017.rc759435863@nixpkgs.nixlore.dev>
In-Reply-To: <148017.patch.4e4743cba672@nixpkgs.nixlore.dev>
References: <148017@nixpkgs.nixlore.dev> <148017.patch.4e4743cba672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148017#discussion_r759435863
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/repseek/default.nix b/pkgs/applications/science/biology/repseek/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    url = "https://bioinfo.mnhn.fr/abi/public/RepSeek/RepSeek.${version}.tgz";
> +    sha256 = "1jiknji3ivrv7zmrfbf2mccfpdwhin3lfxfsciaqwf69b3sda8nf";
> +  };
> +
> +  preConfigure = ''
> +    mkdir -p $out/bin
> +    substituteInPlace Makefile --replace "INSTALLDIR = \$\$HOME/bin" "INSTALLDIR = $out/bin/"
> +    substituteInPlace Makefile --replace "CC= gcc" "CC = $CC"

```suggestion
    substituteInPlace Makefile \
      --replace "INSTALLDIR = \$\$HOME/bin" "INSTALLDIR = $out/bin/" \
      --replace "CC= gcc" "CC = $CC"
```
we can combine that

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.llfuse: 1.3.6 -> 1.3.8, fix tests
Date: Mon, 07 Dec 2020 21:33:54 +0000
Message-ID: <106279.rc537848904@nixpkgs.nixlore.dev>
In-Reply-To: <106279.patch.e18ac58be9ca@nixpkgs.nixlore.dev>
References: <106279@nixpkgs.nixlore.dev> <106279.patch.e18ac58be9ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106279#discussion_r537848904
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llfuse/default.nix b/pkgs/development/python-modules/llfuse/default.nix
> @@ -8,30 +8,26 @@ in
> [...]
> +  version = "1.3.8";
>  
>    src = fetchurl {
> -    url = "mirror://pypi/l/llfuse/${pname}-${version}.tar.bz2";
> -    sha256 = "1j9fzxpgmb4rxxyl9jcf84zvznhgi3hnh4hg5vb0qaslxkvng8ii";
> +    url = "mirror://pypi/l/llfuse/${pname}-${version}.tar.gz";
> +    sha256 = "1g2cdhdqrb6m7655qp61pn61pwj1ql61cdzhr2jvl3w4i8877ddr";
>    };

I would prefer to use pypi as tar.gz is the default extension
```
  src = fetchPypi {
    inherit pname version;
    sha256 = "1g2cdhdqrb6m7655qp61pn61pwj1ql61cdzhr2jvl3w4i8877ddr";
  };
```

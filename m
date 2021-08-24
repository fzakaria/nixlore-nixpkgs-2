From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hp2p: init at 3.3
Date: Tue, 24 Aug 2021 08:34:59 +0000
Message-ID: <96998.rc694638009@nixpkgs.nixlore.dev>
In-Reply-To: <96998.rc644662396@nixpkgs.nixlore.dev>
References: <96998@nixpkgs.nixlore.dev> <96998.rc644662396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96998#discussion_r694638009
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hp2p/default.nix b/pkgs/tools/networking/hp2p/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = "${version}";
> +    sha256 = "0zvlwb941rlp3vrf9yzv7njgpj3mh4671ch7qvxfa4hq2ivd52br";
> +  };
> +
> +  enableParallelBuilding = true;
> +  nativeBuildInputs = [ autoconf automake python2Packages.wrapPython ];
> +  buildInputs = [ openmpi ] ++ (with python2Packages; [ python numpy matplotlib plotly ]) ;
> +  pythonPath = (with python2Packages; [ numpy matplotlib plotly ]) ;

I'll try to patch it, as we now have a problem with python2:
```
[bzizou@bart:~/git/nixpkgs]$ nix-build -A hp2p
error: pyrsistent-0.17.3 not supported for interpreter python2.7
```

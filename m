From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellar-core: 0.5.1 -> 17.0.0
Date: Mon, 24 May 2021 03:26:15 +0000
Message-ID: <123294.rc637664105@nixpkgs.nixlore.dev>
In-Reply-To: <123294.rc634969405@nixpkgs.nixlore.dev>
References: <123294@nixpkgs.nixlore.dev> <123294.rc634969405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123294#discussion_r637664105
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/stellar-core.nix b/pkgs/applications/blockchains/stellar-core.nix
> @@ -1,31 +1,26 @@
> [...]
> +    sha256 = "1ngl8yjqb8xzhdwzlxzzxf14q2hgwy2ysb17sn5380rrn0jswin1";
>      fetchSubmodules = true;
> -    leaveDotGit = true;
>    };
>  
> -  nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ autoconf automake libtool git ];
> +  nativeBuildInputs = [ automake autoconf git libtool pkg-config ];

Fails to build:
```
automake: error: cannot open < lib/medida.mk: No such file or directory
autoreconf: error: automake failed with exit status: 1
builder for '/nix/store/gmd8jwvgdp8x2fh554978960gmr6mdxi-stellar-core-17.0.0.drv' failed with exit code 1
error: build of '/nix/store/gmd8jwvgdp8x2fh554978960gmr6mdxi-stellar-core-17.0.0.drv' failed
```

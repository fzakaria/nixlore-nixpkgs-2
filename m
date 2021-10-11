From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zesarux: init at 10.0
Date: Mon, 11 Oct 2021 21:06:59 +0000
Message-ID: <141281.rc726568159@nixpkgs.nixlore.dev>
In-Reply-To: <141281.rc726529907@nixpkgs.nixlore.dev>
References: <141281@nixpkgs.nixlore.dev> <141281.rc726529907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141281#discussion_r726568159
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/zesarux/default.nix b/pkgs/misc/emulators/zesarux/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    patchShebangs ./configure *.sh
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    ./generate_install_sh.sh
> +    patchShebangs ./install.sh

Nope. 

Indeed, the `install:` directive inside the Makefile is just

```makefile
install:
    ./generate_install_sh.sh
    ./install.sh
```

The first line generates the `./install.sh` script; however, running it barfs with a `no such interpreter` message.

So, I replicated the installation procedure externally, `patchShebangs` ing the generated file.

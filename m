From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlxbf-bootctl: init at 1.1-6
Date: Mon, 15 May 2023 14:42:55 +0000
Message-ID: <232051.rc1193946689@nixpkgs.nixlore.dev>
In-Reply-To: <232051.rc1193933168@nixpkgs.nixlore.dev>
References: <232051@nixpkgs.nixlore.dev> <232051.rc1193933168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232051#discussion_r1193946689
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mlxbf-bootctl/default.nix b/pkgs/tools/misc/mlxbf-bootctl/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = pname;
> +    rev = "${pname}-${version}";
> +    hash = "sha256-F49ZZtty+NARXA/doAFLhsQn4XkPW6GWLXGy4waIaM0=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p "$out"/bin
> +    cp -a mlxbf-bootctl "$out"/bin/

~~Sadly they hardcde $(DESTDIR)/sbin :(
https://github.com/Mellanox/mlxbf-bootctl/blob/master/Makefile#LL2C1-L2C16~~

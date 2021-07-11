From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n2n: init at 2.8
Date: Sun, 11 Jul 2021 15:58:12 +0000
Message-ID: <129914.rc667501637@nixpkgs.nixlore.dev>
In-Reply-To: <129914.rc667482418@nixpkgs.nixlore.dev>
References: <129914@nixpkgs.nixlore.dev> <129914.rc667482418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129914#discussion_r667501637
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/n2n/default.nix b/pkgs/tools/networking/n2n/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ autoconf automake pkg-config ];
> +
> +  preConfigure = ''
> +    patchShebangs autogen.sh
> +    ./autogen.sh
> +  '';

I don't think so, but admittedly I barely know anything about how autotools work. It looks like `autogen.sh` adds version information to the configure script and then runs `autoreconf`. Since we have to patch `autogen.sh` anyway, I think just running it afterwards is shorter and clearer than adding a magic hook.

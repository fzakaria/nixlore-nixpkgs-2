From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptraf-ng: 1.1.4 -> 1.2.1
Date: Mon, 28 Dec 2020 15:12:25 +0000
Message-ID: <107793.rc549381819@nixpkgs.nixlore.dev>
In-Reply-To: <107793.patch.c4b7f5d7a683@nixpkgs.nixlore.dev>
References: <107793@nixpkgs.nixlore.dev> <107793.patch.c4b7f5d7a683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107793#discussion_r549381819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/iptraf-ng/default.nix b/pkgs/applications/networking/iptraf-ng/default.nix
> @@ -1,24 +1,25 @@
> [...]
>  
>    buildInputs = [ ncurses ];
>  
> -  configurePhase = ''
> -    ./configure --prefix=$out/usr --sysconfdir=$out/etc \
> -                --localstatedir=$out/var --sbindir=$out/bin
> +  installPhase = ''
> +    make DESTDIR="$out" prefix=/usr sbindir=/bin sysconfdir=/etc localstatedir=/var install

I would prefer if we used makeFlags here.

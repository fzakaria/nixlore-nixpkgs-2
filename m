From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popsicle: init at unstable-2021-12-20
Date: Fri, 31 Dec 2021 13:10:05 +0000
Message-ID: <152856.rc777002360@nixpkgs.nixlore.dev>
In-Reply-To: <152856.rc777001350@nixpkgs.nixlore.dev>
References: <152856@nixpkgs.nixlore.dev> <152856.rc777001350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152856#discussion_r777002360
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/popsicle/default.nix b/pkgs/tools/misc/popsicle/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ]);
> +
> +  installPhase = ''
> +    make install PREFIX=$out DESTDIR=$out
> +
> +    mv $out/usr/local/* $out
> +    rm $out/usr  -rf
> +  '';

Maybe we can avoid setting `DESTDIR`? See #65718 for more details.

From: "13r0ck" <13r0ck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popsicle: init at unstable-2021-12-20
Date: Mon, 03 Jan 2022 23:51:43 +0000
Message-ID: <152856.rc777758271@nixpkgs.nixlore.dev>
In-Reply-To: <152856.rc777001350@nixpkgs.nixlore.dev>
References: <152856@nixpkgs.nixlore.dev> <152856.rc777001350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152856#discussion_r777758271
X-GitHub-Login: 13r0ck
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

I changed the syntax as suggested,
I couldn't get it to build without destdir. Any suggestions?

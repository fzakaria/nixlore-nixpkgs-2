From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alan: init at 3.0beta8
Date: Sat, 16 Apr 2022 21:09:45 +0000
Message-ID: <164982.rc851671238@nixpkgs.nixlore.dev>
In-Reply-To: <164982.patch.5d6f12dbcf73@nixpkgs.nixlore.dev>
References: <164982@nixpkgs.nixlore.dev> <164982.patch.5d6f12dbcf73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164982#discussion_r851671238
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/alan/default.nix b/pkgs/development/compilers/alan/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    sed -i 's/-O0/-O2/g' compiler/Makefile.common
> +    sed -i 's/-Og/-O2/g' interpreter/Makefile.common
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share/alan/examples
> +    # Build the release tarball
> +    make package

The program itself is compiled in buildPhase, right?

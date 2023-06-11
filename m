From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djgpp: init at 12.2.0
Date: Sun, 11 Jun 2023 22:59:49 +0000
Message-ID: <237151.rc1225948653@nixpkgs.nixlore.dev>
In-Reply-To: <237151.patch.0eb5ca0a1e94@nixpkgs.nixlore.dev>
References: <237151@nixpkgs.nixlore.dev> <237151.patch.0eb5ca0a1e94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237151#discussion_r1225948653
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/djgpp/default.nix b/pkgs/development/compilers/djgpp/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +  '' + lib.optionalString i686Build ''
> +    sed -e 's/i586/i686/g' -e 's:"Building DXE tools.":"Building DXE tools." ; for Z in src/{makefile.def,dxe/makefile.dxe} ; do ( sed "s/i586/i686/g" $Z > $Z-i686 ; mv -v $Z{-i686,} ) ; done :g' script/${version} >script/${buildVersion}
> +    chmod -v 755 script/${buildVersion}
> +    sed -e 's/i586/i686/g' setenv/setenv >setenv/setenv-i686
> +    mv -v setenv/setenv{-i686,}
> +  '';
> +
> +  buildInputs = [ bison curl file flex makeWrapper perl texinfo unzip which ];

One per line.

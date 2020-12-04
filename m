From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickfix: init at 1.15.1
Date: Fri, 04 Dec 2020 12:29:54 +0000
Message-ID: <105843.rc536065350@nixpkgs.nixlore.dev>
In-Reply-To: <105843.patch.d9c217495ce0@nixpkgs.nixlore.dev>
References: <105843@nixpkgs.nixlore.dev> <105843.patch.d9c217495ce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105843#discussion_r536065350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quickfix/default.nix b/pkgs/development/libraries/quickfix/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    rev =  "v${version}";
> +    sha256 = "1fgpwgvyw992mbiawgza34427aakn5zrik3sjld0i924a9d17qwg";
> +  };
> +
> +  # This ugly mess is to not build or link the unittests, which do not compile with c++17
> +  preConfigure = ''
> +     substituteInPlace ./src/Makefile.am --replace 'LDFLAGS =-L../UnitTest++ -lUnitTest++' ' '
> +     substituteInPlace ./src/Makefile.am --replace 'noinst_PROGRAMS = at ut pt' 'noinst_PROGRAMS = at pt'

```suggestion
     substituteInPlace ./src/Makefile.am \
       --replace 'LDFLAGS =-L../UnitTest++ -lUnitTest++' ' ' \
       --replace 'noinst_PROGRAMS = at ut pt' 'noinst_PROGRAMS = at pt'
```

Also you can do this.

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitecpp: init 3.1.1
Date: Tue, 30 Mar 2021 17:24:13 +0000
Message-ID: <99063.rc604292245@nixpkgs.nixlore.dev>
In-Reply-To: <99063.patch.c1290daeaa29@nixpkgs.nixlore.dev>
References: <99063@nixpkgs.nixlore.dev> <99063.patch.c1290daeaa29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99063#discussion_r604292245
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlitecpp/default.nix b/pkgs/development/libraries/sqlitecpp/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "SRombauts";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1c2yyipiqswi5sf9xmpsgw6l1illzmcpkjm56agk6kl2hay23lgr";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];

I have just built sqlitecpp in a branch of mine for testing something, and I did:

```suggestion
  nativeBuildInputs = [ cmake python3 ];
  checkInputs = [ cppcheck gtest ];
  buildInputs = [
    sqlite
  ];
  doCheck = true;

  cmakeFlags = [
    "-DSQLITECPP_INTERNAL_SQLITE=OFF"
    "-DSQLITECPP_BUILD_TESTS=ON"
  ];
```

This uses our version of sqlite, and not the bundled one, and it builds tests and runs them. I did noticed that using sqlitecpp as a dependency requires sqlite to be propagated, perhaps we should add it to `propagatedBuildInputs` but not doing that won't be too bad.

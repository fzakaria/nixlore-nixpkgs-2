From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitecpp: init 3.1.1
Date: Tue, 20 Apr 2021 09:44:42 +0000
Message-ID: <99063.rc616522633@nixpkgs.nixlore.dev>
In-Reply-To: <99063.patch.c1290daeaa29@nixpkgs.nixlore.dev>
References: <99063@nixpkgs.nixlore.dev> <99063.patch.c1290daeaa29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99063#discussion_r616522633
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlitecpp/default.nix b/pkgs/development/libraries/sqlitecpp/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  checkInputs = [ cppcheck gtest ];
> +  buildInputs = [ sqlite ];
> +  doCheck = true;
> +
> +  cmakeFlags = [ "-DSQLITECPP_INTERNAL_SQLITE=OFF" "-DSQLITECPP_BUILD_TESTS=ON" ];

Personal preference, making future diffs easier to read:

```suggestion
  cmakeFlags = [
    "-DSQLITECPP_INTERNAL_SQLITE=OFF"
    "-DSQLITECPP_BUILD_TESTS=ON"
  ];
```

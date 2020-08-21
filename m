From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-kcc: init at 4.0.0
Date: Fri, 21 Aug 2020 15:34:49 +0000
Message-ID: <95891.rc474774267@nixpkgs.nixlore.dev>
In-Reply-To: <95891.patch.cfa59f2cdb7c@nixpkgs.nixlore.dev>
References: <95891@nixpkgs.nixlore.dev> <95891.patch.cfa59f2cdb7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95891#discussion_r474774267
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/kcc/default.nix b/pkgs/development/compilers/kcc/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "KnightOS";
> +    repo = "kcc";
> +    rev = version;
> +    sha256 = "1cd226nqbxq32mppkljavq1kb74jqfqns9r7fskszr42hbygynk4";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkgconfig boost asciidoc bison flex ];

```suggestion
  nativeBuildInputs = [ cmake boost bison flex ];
```

I don't think `pkgconfig` and `asciidoc` are actually used. Also note that `pkgconfig` is an alias for `pkg-config`.

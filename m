From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap.gnumake: init at 4.4.1
Date: Wed, 10 May 2023 06:39:34 +0000
Message-ID: <231019.rc1189421892@nixpkgs.nixlore.dev>
In-Reply-To: <231019.patch.459643f5d231@nixpkgs.nixlore.dev>
References: <231019@nixpkgs.nixlore.dev> <231019.patch.459643f5d231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231019#discussion_r1189421892
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnumake/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnumake/default.nix
> @@ -0,0 +1,167 @@
> [...]
> +    "-DSCCS_GET=\\\"get\\\""
> +    "-DSTDC_HEADERS"
> +    "-Dsig_atomic_t=int"
> +    "-Dvfork=fork"
> +  ];
> +
> +  # Maintenance note: list of source files derived from Basic.mk
> +  make_SOURCES = lib.splitString " " (

This hopefully should be the last package (alongside `gnupatch` and `mes`) that will require manually maintaining source file lists in nix! From here on we can use Makefiles to make build scripts cleaner and easier to sync with version updates!

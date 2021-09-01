From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 20.1.8 -> {20.1.17, 20.2.14, 21.1.7}
Date: Wed, 01 Sep 2021 08:12:28 +0000
Message-ID: <124378.rc699984057@nixpkgs.nixlore.dev>
In-Reply-To: <124378.patch.b6be19a3de25@nixpkgs.nixlore.dev>
References: <124378@nixpkgs.nixlore.dev> <124378.patch.b6be19a3de25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124378#discussion_r699984057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/generic.nix b/pkgs/servers/sql/cockroachdb/generic.nix
> @@ -0,0 +1,69 @@
> [...]
> +    url = "https://binaries.cockroachdb.com/cockroach-v${version}.src.tgz";
> +    inherit sha256;
> +  };
> +  vendorSha256 = null;
> +
> +  NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isGNU [ "-Wno-error=deprecated-copy" "-Wno-error=redundant-move" "-Wno-error=pessimizing-move" ];
> +
> +  inherit nativeBuildInputs buildInputs;

```suggestion
  nativeBuildInputs = [ installShellFiles cmake xz which autoconf ];

  buildInputs = if stdenv.isDarwin then [ libunwind libedit ] else [ ncurses6 ];
```

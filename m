From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koka: init at 2.1.1
Date: Thu, 25 Mar 2021 13:41:53 +0000
Message-ID: <117447.rc601495648@nixpkgs.nixlore.dev>
In-Reply-To: <117447.patch.87070c714369@nixpkgs.nixlore.dev>
References: <117447@nixpkgs.nixlore.dev> <117447.patch.87070c714369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117447#discussion_r601495648
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/koka/default.nix b/pkgs/development/compilers/koka/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +  kklib = stdenv.mkDerivation {
> +    pname = "kklib";
> +    inherit version;
> +    src = "${src}/kklib";
> +    nativeBuildInputs = [ cmake ];
> +  };
> +  runtimeDeps = [ cmake buildPackages.stdenv.cc ];

having the C compiler in here is not necessary technically if you set `CC`.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.adblock: init at 0.4.0
Date: Mon, 04 Jan 2021 03:51:18 +0000
Message-ID: <108271.rc551106730@nixpkgs.nixlore.dev>
In-Reply-To: <108271.patch.e98eb350233f@nixpkgs.nixlore.dev>
References: <108271@nixpkgs.nixlore.dev> <108271.patch.e98eb350233f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108271#discussion_r551106730
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adblock/default.nix b/pkgs/development/python-modules/adblock/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  buildInputs = [ openssl ]
> +    ++ lib.optionals stdenv.isDarwin [ CoreFoundation Security ];
> +
> +  PSL_PATH = "${publicsuffix-list}/share/publicsuffix/public_suffix_list.dat";
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    maturin build --release --manylinux off --strip

~~This is missing -j$NIX_CORES and --froozen. I would prefer it if you used cargoBuildFlags.~~

This is maturin not cargo. I think we need a wrapper or hook for this.

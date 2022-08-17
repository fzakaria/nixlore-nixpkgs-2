From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbmc: init at 5.63.0
Date: Wed, 17 Aug 2022 23:53:33 +0000
Message-ID: <181597.rc948535231@nixpkgs.nixlore.dev>
In-Reply-To: <181597.patch.298cf4496e4d@nixpkgs.nixlore.dev>
References: <181597@nixpkgs.nixlore.dev> <181597.patch.298cf4496e4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181597#discussion_r948535231
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/cbmc/default.nix b/pkgs/applications/science/logic/cbmc/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  # TODO: add jbmc support
> +  cmakeFlags = [ "-DWITH_JBMC=OFF" "-Dsat_impl=cadical" "-Dcadical_INCLUDE_DIR=${cadical.dev}/include" ];
> +
> +  preConfigure = ''
> +    # fix library_check.sh interpreter error
> +    patchShebangs .
> +  '';

This can go in `postPatch`.

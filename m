From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] py-spy: init at 0.3.3
Date: Mon, 23 Nov 2020 18:27:35 +0000
Message-ID: <104695.rc528911042@nixpkgs.nixlore.dev>
In-Reply-To: <104695.patch.28039d8f5639@nixpkgs.nixlore.dev>
References: <104695@nixpkgs.nixlore.dev> <104695.patch.28039d8f5639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104695#discussion_r528911042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/py-spy/default.nix b/pkgs/development/tools/py-spy/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  NIX_CFLAGS_COMPILE = "-L${libunwind}/lib";
> +
> +  # error: linker `arm-linux-gnueabihf-gcc` not found
> +  preConfigure = stdenv.lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
> +    export RUSTFLAGS="-Clinker=$CC"
> +  '';
> +
> +  doCheck = false;

Can you comment why you disabled the tests? Take they to long?

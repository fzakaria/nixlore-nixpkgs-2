From: "ilmotta" <ilmotta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Mon, 07 Nov 2022 22:11:37 +0000
Message-ID: <193679.rc1015949610@nixpkgs.nixlore.dev>
In-Reply-To: <193679.patch.5a61ea31716a@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.patch.5a61ea31716a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1015949610
X-GitHub-Login: ilmotta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nwaku/default.nix b/pkgs/tools/security/nwaku/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  buildCompiler = ''
> +    # Necessary for nim cache creation
> +    export HOME=$PWD
> +    make -j$NIX_BUILD_CORES build-nim
> +    export PATH="$PWD/vendor/nimbus-build-system/vendor/Nim/bin:$PATH"
> +  '';
> +
> +  installPhase = ''

Should we add the pre/post hooks in the install phase? This can be important for users that call `overrideAttrs`.

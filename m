From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Wed, 16 Nov 2022 12:49:26 +0000
Message-ID: <193679.rc1023952093@nixpkgs.nixlore.dev>
In-Reply-To: <193679.rc1015949610@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.rc1015949610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1023952093
X-GitHub-Login: jakubgs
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

Sure, good point.

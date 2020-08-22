From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdt: init at 1.3.3
Date: Sat, 22 Aug 2020 23:39:47 +0000
Message-ID: <96038.rc475149445@nixpkgs.nixlore.dev>
In-Reply-To: <96038.patch.016dad9debb8@nixpkgs.nixlore.dev>
References: <96038@nixpkgs.nixlore.dev> <96038.patch.016dad9debb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96038#discussion_r475149445
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/hdt/default.nix b/pkgs/misc/hdt/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "hdt-cpp";
> +    rev = "v${version}";
> +    sha256 = "1vsq80jnix6cy78ayag7v8ajyw7h8dqyad1q6xkf2hzz3skvr34z";
> +  };
> +
> +  phases = "unpackPhase patchPhase preConfigurePhases configurePhase buildPhase installPhase";
> +
> +  buildInputs = [ automake autoconf libtool zlib pkg-config serd ];

1. Only `serd` and `zlib` should go here.
2. Drop `automake` and `autoconf`
3. Add `nativeBuildInputs = [ autoreconfHook libtool pkgconfig ];`

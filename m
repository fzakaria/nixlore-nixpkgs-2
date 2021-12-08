From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elm-test-rs: init at 2.0
Date: Wed, 08 Dec 2021 10:33:35 +0000
Message-ID: <149586.rc764741098@nixpkgs.nixlore.dev>
In-Reply-To: <149586.patch.2cac5a75f112@nixpkgs.nixlore.dev>
References: <149586@nixpkgs.nixlore.dev> <149586.patch.2cac5a75f112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149586#discussion_r764741098
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-test-rs.nix b/pkgs/development/compilers/elm/packages/elm-test-rs.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "2.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/mpizenberg/elm-test-rs/archive/v${version}.tar.gz";
> +    sha256 = "sha256:1manr42w613r9vyji7pxx5gb08jcgkdxv29qqylrqlwxa8d5dcid";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];

I'm not sure if this is necessary. Have you tried to compile without pkg-config? I think rust relies on pkg-config only when linking to c libs which I don't think is done in case of this binary.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opusfile: fix windows compilation
Date: Thu, 29 Apr 2021 23:50:20 +0000
Message-ID: <120912.rc623497453@nixpkgs.nixlore.dev>
In-Reply-To: <120912.patch.e1b933ccdc67@nixpkgs.nixlore.dev>
References: <120912@nixpkgs.nixlore.dev> <120912.patch.e1b933ccdc67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120912#discussion_r623497453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/opusfile/default.nix b/pkgs/applications/audio/opusfile/default.nix
> @@ -1,23 +1,27 @@
> [...]
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [ openssl libogg ];
>    propagatedBuildInputs = [ libopus ];
> -  patches = [ ./include-multistream.patch ];
> +  patches = [ ./include-multistream.patch ]
> +    # fixes problem with openssl 1.1 dependency
> +    # see https://github.com/xiph/opusfile/issues/13
> +    ++ lib.optionals stdenv.hostPlatform.isWindows [ ./disable-cert-store.patch ];

Can we apply this unconditional?

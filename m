From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opusfile: fix windows compilation
Date: Fri, 30 Apr 2021 00:42:52 +0000
Message-ID: <120912.rc623513750@nixpkgs.nixlore.dev>
In-Reply-To: <120912.rc623497453@nixpkgs.nixlore.dev>
References: <120912@nixpkgs.nixlore.dev> <120912.rc623497453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120912#discussion_r623513750
X-GitHub-Login: Radvendii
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

opusfile *builds* fine for linux with this patch in, but it seems like it turns off some feature that might be needed by some downstream packages.

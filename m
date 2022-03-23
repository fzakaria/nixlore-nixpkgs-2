From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptomator: 1.5.15 -> 1.6.7
Date: Wed, 23 Mar 2022 06:47:28 +0000
Message-ID: <160628.rc832901618@nixpkgs.nixlore.dev>
In-Reply-To: <160628.patch.a2c06170a3c2@nixpkgs.nixlore.dev>
References: <160628@nixpkgs.nixlore.dev> <160628.patch.a2c06170a3c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160628#discussion_r832901618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/jffi/default.nix b/pkgs/development/libraries/java/jffi/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  nativeBuildInputs = [ jdk ant texinfo pkg-config ];
> +  buildInputs = [ libffi ] ;
> +
> +  buildPhase = ''
> +    # The pkg-config script in the build.xml doesn't work propery
> +    # set the lib path manually to work around this.
> +    export LIBFFI_LIBS="${libffi}/lib/libffi.so"

Shouldn't we fix it rather than setting always the env?

From: "storvik" <storvik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clpm: init at 0.3.5
Date: Sun, 10 Jan 2021 05:14:43 +0000
Message-ID: <108849.rc554512817@nixpkgs.nixlore.dev>
In-Reply-To: <108849.rc554445261@nixpkgs.nixlore.dev>
References: <108849@nixpkgs.nixlore.dev> <108849.rc554445261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108849#discussion_r554512817
X-GitHub-Login: storvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clpm/default.nix b/pkgs/development/tools/clpm/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  libssl = openssl.out;
> +
> +  buildPhase = ''
> +    # Libs are copied working directory to avoid error when build script tries to deploy them
> +    cp $libssl/lib/libcrypto.so.* .
> +    cp $libssl/lib/libssl.so.* .

Ahh, of course. Thanks for this!

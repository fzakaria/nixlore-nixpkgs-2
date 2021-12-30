From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Thu, 30 Dec 2021 10:56:49 +0000
Message-ID: <152626.rc776674865@nixpkgs.nixlore.dev>
In-Reply-To: <152626.rc776666984@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev> <152626.rc776666984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#discussion_r776674865
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/generic.nix b/pkgs/servers/sql/cockroachdb/generic.nix
> @@ -0,0 +1,63 @@
> [...]
> +  buildInputs = if stdenv.isDarwin then [ libunwind libedit ] else [ ncurses6 ];
> +
> +  postPatch = ''
> +    patchShebangs .
> +  '';
> +  buildPhase = ''
> +    runHook preBuild
> +    make buildoss

`buildGoModule` doesn't respect `makeFlags` (or even run `make`) so it needs to done as it is currently.

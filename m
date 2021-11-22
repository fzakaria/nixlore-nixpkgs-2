From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p2pool: init at 1.4
Date: Mon, 22 Nov 2021 13:48:12 +0000
Message-ID: <146623.rc754294861@nixpkgs.nixlore.dev>
In-Reply-To: <146623.rc754253785@nixpkgs.nixlore.dev>
References: <146623@nixpkgs.nixlore.dev> <146623.rc754253785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146623#discussion_r754294861
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/p2pool/default.nix b/pkgs/applications/misc/p2pool/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake pkg-config ];
> +  buildInputs = [ libuv zeromq libsodium gss hwloc openssl ];
> +
> +  installPhase = ''
> +    install -vD p2pool $out/bin/p2pool
> +  '';

Even if this derivation itself doesn't use it, maybe someone will try to do `overrideAttrs` and just be confused when it doesn't work as expected.

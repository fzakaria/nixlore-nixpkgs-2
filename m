From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rblake2sum: init at 0.3.1
Date: Sun, 27 Aug 2023 01:52:07 +0000
Message-ID: <251689.rc1306586010@nixpkgs.nixlore.dev>
In-Reply-To: <251689@nixpkgs.nixlore.dev>
References: <251689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251689#discussion_r1306586010
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rblake2sum/default.nix b/pkgs/tools/misc/rblake2sum/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  cargoHash = "sha256-egwL3z7uB4AcRwPT0uPrenyh4FSxhbZKMdkPhRztMbs=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ Security ];
> +
> +  meta = with lib; {
> +    description = "A recursive blake2 digest (hash) of a file-system path";
> +    homepage = "https://github.com/crev-dev/rblake2sum";
> +    license = [ licenses.mit licenses.mpl20 licenses.asl20 ];

I would recommend to just choose one here, for example `mit`, as how this is currently written means all three licensees are applied at the same time. Which is not what the be the meaning upstream.

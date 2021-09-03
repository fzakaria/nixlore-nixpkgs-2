From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libspng: init at 0.7.0-rc3
Date: Fri, 03 Sep 2021 09:43:34 +0000
Message-ID: <136274.rc701755325@nixpkgs.nixlore.dev>
In-Reply-To: <136274.patch.98c880547029@nixpkgs.nixlore.dev>
References: <136274@nixpkgs.nixlore.dev> <136274.patch.98c880547029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136274#discussion_r701755325
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspng/default.nix b/pkgs/development/libraries/libspng/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0n91mr06sr34cqq91738251iaw21h5c4jgjpn0kqfx69ywxcl9fj";
> +  };
> +
> +  buildInputs = [ zlib ];
> +  nativeBuildInputs = [ ninja meson ];
> +

I think you need different build steps here https://libspng.org/docs/build/
The default build step is running `make`. You'll probably need to include your custom buildPhase

When you build it, can you ls into ./result and give the content of the output ? just to make sure it build correctly.

From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Mon, 08 Dec 2025 09:47:29 +0000
Message-ID: <216245.rc2597861735@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.7a3e9ef2a175@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.7a3e9ef2a175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2597861735
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/howdy/package.nix b/pkgs/by-name/ho/howdy/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +    p.pycairo
> +    p.pygobject3
> +  ]);
> +
> +  wrappedPy = writeShellScriptBin "python-howdy-wrapper" ''
> +    export OMP_NUM_THREADS=1
> +    exec ${py.interpreter} "$@"
> +  '';

Not sure why you didn't add this to `gappsWrapperArgs`?

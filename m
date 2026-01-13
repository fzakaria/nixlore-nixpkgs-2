From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 13 Jan 2026 12:49:51 +0000
Message-ID: <216245.rc2686281768@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc2681295107@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc2681295107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2686281768
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/howdy/package.nix b/pkgs/by-name/ho/howdy/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +    p.pycairo
> +    p.pygobject3
> +  ]);
> +
> +  wrappedPy = writeShellScriptBin "python-howdy-wrapper" ''
> +    export OMP_NUM_THREADS=1
> +    exec ${py.interpreter} "$@"
> +  '';

Right, this seems to work.

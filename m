From: "mmarx" <mmarx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Replace lisp-modules with implementation based on github:uthar/nix-cl
Date: Thu, 02 Mar 2023 16:19:31 +0000
Message-ID: <216051.rc1123369887@nixpkgs.nixlore.dev>
In-Reply-To: <216051.rc1111250979@nixpkgs.nixlore.dev>
References: <216051@nixpkgs.nixlore.dev> <216051.rc1111250979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216051#discussion_r1123369887
X-GitHub-Login: mmarx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/default.nix b/pkgs/development/lisp-modules/default.nix
> @@ -0,0 +1,299 @@
> [...]
> +      dontStrip = true;
> +
> +    } // (args // {
> +      src = if builtins.length (args.patches or []) > 0
> +            then pkgs.applyPatches { inherit (args) src patches; }
> +            else args.src;
> +      patches = [];
> +      propagatedBuildInputs = args.propagatedBuildInputs or []

If I recall correctly, there were some systems that need runtime dependencies present at load time (they call `trivial-package-manager`'s `ensure-program` as part of the `load-op`), and propagated build inputs from such packages were not propagated to a `lispWithPackages`.

From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sat, 03 Sep 2022 17:58:27 +0000
Message-ID: <189539.rc962186492@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc962088417@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc962088417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r962186492
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  inherit npmDeps;
> +
> +  nativeBuildInputs = nativeBuildInputs ++ [ npmConfigHook npmBuildHook npmInstallHook ];
> +  buildInputs = buildInputs ++ [ nodejs ];
> +
> +  strictDeps = true;
> +
> +  passthru = { inherit npmDeps; } // (args.passthru or { }); # TODO: why args.passthru or instead of aliasing it above like the others?

> To clarify, I mean why this isn't done

Do think your example looks cleaner, I'd switch to that. There definitely isn't a functional difference.

From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 20 Jun 2022 19:05:17 +0000
Message-ID: <177578.rc901944558@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901158704@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901158704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901944558
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/make-deps.nix b/pkgs/development/tools/godot/mono/make-deps.nix
> @@ -0,0 +1,71 @@
> [...]
> +      cd source
> +
> +      patchPhase
> +      eval "$configurePhase"
> +      eval "$buildPhase"
> +
> +      nuget-to-nix buildhome/.nuget/packages > "$outdir"/deps.nix
> +    popd

Just to be clear, this `makeDepsPhase` is never used from within a run of `nix build` because it is not specified in `phases`.  This phase is defined only to be exposed as an environment variable, so that when you do `nix-shell -A godot-mono.make-deps`, this variable is in scope.  Then within that shell you can do `eval "$makeDepsPhase"` to run it, which generates the deps.nix file.

The purpose of the runner created by `installRunnerPhase` is just to automate running `eval "$makeDepsPhase` within a nix-shell, so that you can instead do:  `nix run nixpkgs#godot-mono.make-deps`.

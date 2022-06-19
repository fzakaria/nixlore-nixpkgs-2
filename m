From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sun, 19 Jun 2022 23:11:47 +0000
Message-ID: <177578.rc901169670@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901158704@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901158704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901169670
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

What things would need to be sorted into phases exactly?  This is a script that runs within a nix shell and executes phases explicitly.  This is done this way specifically because it cannot be done within a nix build.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sun, 19 Jun 2022 21:19:38 +0000
Message-ID: <177578.rc901158704@nixpkgs.nixlore.dev>
In-Reply-To: <177578.r1011566964@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.r1011566964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901158704
X-GitHub-Login: SuperSandro2000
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

This is a horrible hacky way to run things. Please sort those things into the right phases.

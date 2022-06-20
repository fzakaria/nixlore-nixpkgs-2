From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 20 Jun 2022 19:27:03 +0000
Message-ID: <177578.rc901954559@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901158704@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901158704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901954559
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

Also, the reason I wrote the script as something that runs inside a nix-shell is so that it can use the unpack, configure, and build phases from the derivation.  This avoids the need to have a bash script that duplicates all the details of these steps.  It basically means we get a bash script that says "run these phases of this derivation in a non-sandboxed context, so that the build phase can access the internet".

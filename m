From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 20 Jun 2022 15:18:11 +0000
Message-ID: <177578.rc901785840@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901158704@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901158704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901785840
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

It shouldn't be done like this. Use the normal phases and disable the one or two which shouldn't be run or write everything that is required into the script.

From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sun, 19 Jun 2022 23:24:29 +0000
Message-ID: <177578.rc901170998@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901158226@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901158226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901170998
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/default.nix b/pkgs/development/tools/godot/mono/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +  nugetDeps = mkNugetDeps { name = "deps"; nugetDeps = import ./deps.nix; };
> +
> +  nugetSource =
> +    mkNugetSource {
> +      name = "${self.pname}-nuget-source";
> +      description = "A Nuget source with dependencies for ${self.pname}";
> +      deps = [ self.nugetDeps ];
> +    };

I initially had that, but then decided it might be helpful to be able to see the nugetDeps from nix-shell.  Making it an attribute of its own makes `$nugetDeps` refer to its path.

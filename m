From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 20 Jun 2022 13:17:04 +0000
Message-ID: <177578.rc901652041@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901158226@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901158226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901652041
X-GitHub-Login: SuperSandro2000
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

I found one other user of mkNugetSource and that one hides the variable in a let in prefixed with an underscore which means it should be treated privately https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/writers/default.nix#L309-L315

From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 20 Jun 2022 18:35:57 +0000
Message-ID: <177578.rc901930369@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901158226@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901158226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901930369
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

Why does the fact that another derivation is using it privately mean it *should* be used privately.  (Also, by "privately" I'm assuming you mean "not shared with the phases as environment variables".)

In any case, `nugetDeps` and `nugetSource` are not needed by the phases.  The only reason I left them in as attributes was for the convenience of _seeing_ them.  However, a better way to do this is passthru, which accomplishes the "privacy" of a let, while still being overridable and accessible to someone who wants to see what they contain.  I'll make this change.

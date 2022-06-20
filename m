From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 20 Jun 2022 17:42:46 +0000
Message-ID: <177578.rc901889481@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901779086@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901779086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901889481
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/make-deps.nix b/pkgs/development/tools/godot/mono/make-deps.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +godot-mono.overrideAttrs (self: base: {
> +  pname = "godot-mono-make-deps";
> +
> +  nativeBuildInputs = base.nativeBuildInputs ++ [ nuget-to-nix ];
> +
> +  outputs = [ "out" ];
> +  phases = [ "installRunnerPhase" ];

Why not?  This derivation inherits all the phases of the `godot-mono` derivation.  It _should_ inherit these, because they're used within the nix-shell environment.  However, when doing a nix build, I don't want them to actually run.  I only want the runner to be installed.  And `installRunnerPhase` can't be renamed to `installPhase`, because there's already an installPhase which installs godot mono.

From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Wed, 22 Jun 2022 17:58:05 +0000
Message-ID: <177578.rc904079201@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901779086@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901779086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r904079201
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

Err, I guess I can rename it, actually.  The underlying installPhase is never used here.  It stops at the buildPhase.  So it technically can be renamed.

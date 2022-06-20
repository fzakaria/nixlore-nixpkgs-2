From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 20 Jun 2022 19:14:18 +0000
Message-ID: <177578.rc901948731@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901779462@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901779462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901948731
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/make-deps.nix b/pkgs/development/tools/godot/mono/make-deps.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  outputs = [ "out" ];
> +  phases = [ "installRunnerPhase" ];
> +
> +  installRunnerPhase = ''
> +    mkdir -p "$out"
> +    cp -R "$runner"/. "$out"
> +  '';

I had considered splitting the current `make-deps.nix` into two derivations (this is actually what yusdacra had initially suggested): one that provides the build environment in which a deps.nix can be generated, and one that provides a script that can be run to nix-shell into that build environment and then generate deps.nix within it.

However, I realized that the former would have no output, as it isn't to be used with nix build, so I may as well have its output be the runner script itself.  I don't like the fact that I had to copy the output from the runner script derivation into the output of the make-deps derivation, but I didn't see a better way to say "make the output of this derivation be the output of this other derivation".

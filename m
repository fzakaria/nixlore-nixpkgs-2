From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 20 Jun 2022 19:18:47 +0000
Message-ID: <177578.rc901950751@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901784425@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901784425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901950751
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/make-deps.nix b/pkgs/development/tools/godot/mono/make-deps.nix
> @@ -0,0 +1,71 @@
> [...]
> +# with a sandboxed Nix build, so instead of building the deps.nix directly, it builds a
> +# script that can be run to generate it.  Thus, to use this derivation, simply do:
> +#
> +# $ nix run <path-to-nixpkgs>#godot-mono.make-deps [outdir]
> +#
> +# The work will all be done in the specified outdir, and the resulting deps.nix will be
> +# placed in it at the end. If you don't provide an outdir, a temporary one will be created
> +# in your tmpfs. The final line of output will specify the path to the resulting deps.nix.

When I was testing, I ran out of space in my nix-shell tmpfs until I deleted the folders from past runs.  I figured having the _option_ to run in a specified directory would provide a workaround in case someone's tmpfs is smaller or something.

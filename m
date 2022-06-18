From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sat, 18 Jun 2022 07:10:47 +0000
Message-ID: <177578.rc900708819@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc900017065@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc900017065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r900708819
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/make-deps.nix b/pkgs/development/tools/godot/mono/make-deps.nix
> @@ -0,0 +1,56 @@
> [...]
> +# or:
> +#
> +# $ nix develop <path-to-nixpkgs>#godot-mono.make-deps
> +# $ eval "$makeDepsPhase"
> +#
> +# If successful, the final line of output will provide the path to the deps.nix in a temp folder.
> +
> +godot-mono.overrideAttrs (self: base: {

How's this?  I combined the two into one derivation because I realized that the main make-deps derivation had no need of an output, so I figured I might as well have the output be the runner script itself.  I'm not sure if this is "hacky" or in bad taste though.  I don't like that I had to explicitly copy the runner script into the $out of the derivation, where having them split doesn't entail that copy.  But it does seem tidy to have it all in one script.

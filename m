From: "90-008" <90-008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Fri, 17 Jun 2022 11:08:13 +0000
Message-ID: <177578.rc900017065@nixpkgs.nixlore.dev>
In-Reply-To: <177578.r1010354764@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.r1010354764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r900017065
X-GitHub-Login: 90-008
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

Instead of exposing this derivation directly and asking the user to execute this manually; why not create a script (with writeScriptBin) that just has `nix-shell --pure ${pkgs.path} -A godot-mono.make-deps --run 'eval "$makeDepsPhase"'`? This way the user can just run a script instead of manually executing the step, which should be less error prone.

As a full example:

move the current make-deps.nix to make-deps-drv.nix

```nix
# make-deps.nix
{writeScriptBin, pkgs, stdenv}:
writeScriptBin "generate-nuget-deps" ''
  #!${stdenv.shell}
  nix-shell --pure ${pkgs.path} -A godot-mono.make-deps-drv --run 'eval "$makeDepsPhase"'
''
```

in `mono/default.nix`:

```nix
{
  # ...
  passthru = {
    # ...
    make-deps-drv = callPackage ./make-deps-drv.nix {};
    make-deps = callPackage ./make-deps.nix {};
    # ...
  };
  # ...
}
```

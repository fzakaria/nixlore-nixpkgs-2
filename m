From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Thu, 04 Aug 2022 01:50:29 +0000
Message-ID: <177578.rc937277731@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc935030334@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc935030334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r937277731
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/make-deps.nix b/pkgs/development/tools/godot/mono/make-deps.nix
> @@ -0,0 +1,75 @@
> +{ godot-mono
> +, lib
> +, nuget-to-nix
> +, path
> +, stdenv
> +}:
> +
> +# This script generates deps.nix in your current directory. To use it, simply do:

I forget why I was having the "runner" script generated as an output of make-deps.nix rather than directly dropping it into a shell script next to the derivation ... However, looking back at it, I'm not sure how I'd hard-code these two substitutions being done:
```sh
#!${stdenv.shell}
nix-shell ${path} -A godot-mono.make-deps --run 'eval "$makeDeps"'
```
If it's generated as an output, it can know the path to the copy of nixpkgs that generated it, which gets put in place of ${path}.  It can also use that nixpkgs's copy of the stdenv.shell to run it.  If I just moved it to a make-deps.sh or something containing that script, I don't know what I'd give it as the shell or nixpkgs path.

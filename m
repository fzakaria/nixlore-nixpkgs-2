From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Fri, 22 Jan 2021 17:04:41 +0000
Message-ID: <109393.rc562773588@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc562534222@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc562534222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r562773588
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/bee/bee-clef.nix b/pkgs/applications/networking/bee/bee-clef.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  # this intentionally reproduces the same directory structure as it
> +  # is in the upstream repo, but only copies the files that are
> +  # needed.
> +  buildCommand = ''
> +    mkdir -p $out/lib/systemd/system
> +    mkdir -p $out/packaging/nix
> +    sed -e 's|ExecStart=.*||' \

@attila-lendvai `stdenv.mkDerivation` has a set of phases it will go through when building a package. First of all there's the `unpackPhase`, which extracts `src` into a directory if it's an archive (here it's not). Then comes the `patchPhase`, where all of the `patches` are applied. `configurePhase` comes next, but it's only relevant if you're building an autotools-style package (and you're not). `buildPhase` is after that, but since you're not actually building anything (just installing it into `$out`), this can be skipped as well. `checkPhase` is where any tests would be run on what was just built in `buildPhase`; again, irrelevant here. `installPhase` is where you actually put files into `$out`. `fixupPhase` is where nixpkgs-specific tweaks are applied (like `patchelf` and wrapper scripts). You can learn more about all of this [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh) and in the nixpkgs manual under the section about phases.

So: in order, unpack -> patch -> configure -> build -> check -> install -> fixup

The suggestion to use patches instead of sed is because the underlying files might change between versions, possibly resulting in your sed invocations no longer doing anything, but you being unaware of this. Say if the `--configdir` option was renamed to `--config-dir`. The sed would simply not find any of these instances, not apply any replacements as a result, but still exit successfully — as nothing about the command actually failed. Patches error out loudly if they no longer apply.

Since patches are static (as you said, they can't refer to `$out`), we need to craft a patch *template* and then substitute in our dynamic values. That's what the `substituteAll` does: it takes a file with a series of placeholders (formatted like `@foo@`, `@bar@`, etc), and fills them in. In the example I gave you, that's what the `inherit` is doing: it's the same as calling `substituteAll { src = ./fix-paths.patch; swaybg = <swaybg from surrounding scope>; }`, which then fills in the `@swaybg@` placeholder with the full path to that package's output.

So: you get a more robust package recipe, while still being able to incorporate dynamic content.

(Note: I have not reviewed whether these are the correct substitutions to make, or whether this package is sane/etc; I just noticed that you were wondering how to do something I had done recently, and thought you'd benefit from seeing it.)

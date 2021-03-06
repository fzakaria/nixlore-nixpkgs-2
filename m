From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Sat, 06 Mar 2021 03:25:32 +0000
Message-ID: <98030.rc588824461@nixpkgs.nixlore.dev>
In-Reply-To: <98030.rc587158384@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev> <98030.rc587158384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#discussion_r588824461
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ] ++ lib.optional alsaSupport alsaLib
> +    ++ lib.optional pulseSupport libpulseaudio;
> +
> +  # https://github.com/raysan5/raylib/wiki/CMake-Build-Options
> +  cmakeFlags = [
> +    "-DUSE_EXTERNAL_GLFW=ON"
> +    "-DSHARED=ON"
> +    "-DBUILD_EXAMPLES=OFF"

Thanks for the suggestion. I appreciate you taking the time to hand-hold me through this.

Looking at the docs, the best phase I could find was the `postInstall` phase.
I copy all the example source to $out/share/doc/${pname}/examples
Then cleanup the root directory which has some CMakeLists.txt, Makefile, *.bat, and other files which shouldn't be relevant.

I looked through the nixpkgs repo and couldn't find any other libraries that build nor copy the examples (SDL/2, cegui, mygui, etc).
(As an aside, I also was unable to get github search to work. I have a feeling the repo is too big)

I think it's good to copy the examples, as you say.
I'm thinking it might be good to build and copy the example binaries too.
Thoughts?
Would this be in `$out/share/bin`?

The only issue is, you would double up on all the assets, as they are in the example files next to the relevant source.
Then CMake moves them to the collective location with the output binaries.
Perhaps this is just more trouble than it's worth and what we've got now is sufficient?

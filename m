From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Sat, 06 Mar 2021 06:28:55 +0000
Message-ID: <98030.rc588842132@nixpkgs.nixlore.dev>
In-Reply-To: <98030.rc587158384@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev> <98030.rc587158384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#discussion_r588842132
X-GitHub-Login: AndersonTorres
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

Yes, the Nixpkgs is a huge monster nowadays. It has almost 2G (and `pkgs/` has 134M) according to `du -sh`.
But you can search the local copy with an utility like ripgrep.

About the installation: Well, I am thinking a bit about it.
The example binaries are not so useful. The end users can copy the source codes of these examples and compile them by themselves.
If the CMake scripts of Raylib does not install these example binaries, then leave them out - forget them.

My suggestion is: 

- Don't install the source code of the examples - yes, forget them;
- If the CMake scripts don't install the examples binaries, forget them too.
- Nonetheless, enable the tests

Yes, it is much squeeze for little juice.

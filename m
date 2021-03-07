From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Sun, 07 Mar 2021 21:12:19 +0000
Message-ID: <98030.rc589088986@nixpkgs.nixlore.dev>
In-Reply-To: <98030.rc587158384@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev> <98030.rc587158384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#discussion_r589088986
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

Well, the mere fact they are compiling without errors is a successful test, even if they are interactive.

But you are right, there is little value in these tests, at least in our current framework. Disable the examples.

(NixOS has a unit test framework, based on virtual machines, and the interactive programs can be controlled on it. But forget this for now.)

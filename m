From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Sat, 06 Mar 2021 13:46:57 +0000
Message-ID: <98030.rc588884275@nixpkgs.nixlore.dev>
In-Reply-To: <98030.rc587158384@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev> <98030.rc587158384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#discussion_r588884275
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

Sorry, when you say "enable the tests", do you mean build the examples but not package them?

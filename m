From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Wed, 03 Mar 2021 02:03:05 +0000
Message-ID: <98030.rc586050442@nixpkgs.nixlore.dev>
In-Reply-To: <98030.rc585678919@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev> <98030.rc585678919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#discussion_r586050442
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    ++ lib.optional pulseSupport libpulseaudio;
> +
> +  # https://github.com/raysan5/raylib/wiki/CMake-Build-Options
> +  cmakeFlags = [
> +    "-DUSE_EXTERNAL_GLFW=ON"
> +    "-DSHARED=ON"
> +    "-DBUILD_EXAMPLES=OFF"
> +  ] ++ lib.optional includeEverything "-DINCLUDE_EVERYTHING=ON";

They are auto-detected in the `cmakeConfigurePhase`?

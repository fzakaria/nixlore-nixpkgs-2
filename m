From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Sun, 07 Mar 2021 03:48:30 +0000
Message-ID: <98030.rc588967465@nixpkgs.nixlore.dev>
In-Reply-To: <98030.rc587158384@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev> <98030.rc587158384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#discussion_r588967465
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

The examples are graphical and require the user to press ESC to exit, they aren't simple CLI programs which quit.
I wouldn't be able to execute them, which I think is what you're recommending I do.
I think this is where our cross-communication is coming in?

I can re-enable them as part of the build, but I think there would be little value there if they're not executed.

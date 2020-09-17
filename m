From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Thu, 17 Sep 2020 07:48:23 +0000
Message-ID: <98030.rc490040228@nixpkgs.nixlore.dev>
In-Reply-To: <98030.rc489369921@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev> <98030.rc489369921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#discussion_r490040228
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    "-DUSE_EXTERNAL_GLFW=ON"
> +    "-DSHARED=ON"
> +  ] ++ lib.optional includeEverything "-DINCLUDE_EVERYTHING=ON";
> +
> +  # disable -Werror=format-security until new version (>3.0.0) is released with this fix
> +  # https://github.com/raysan5/raylib/pull/1305
> +  hardeningDisable = [ "format" ];
> +

`wrapProgram` only wraps executables afaik, not dynamic libraries.

> If I patch the .so files I get:
> `[…] invalid ELF header`

If you `cat` that "library", it most likely placed a script there that sets `LD_LIBRARY_PATH` then tries to `exec` the wrapped library. That'll definitely not work for this.

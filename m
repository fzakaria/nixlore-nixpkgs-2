From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapper: init at 0.4.0
Date: Mon, 26 Jul 2021 12:13:24 +0000
Message-ID: <126080.rc676547329@nixpkgs.nixlore.dev>
In-Reply-To: <126080.rc666289601@nixpkgs.nixlore.dev>
References: <126080@nixpkgs.nixlore.dev> <126080.rc666289601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126080#discussion_r676547329
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/clapper/default.nix b/pkgs/applications/video/clapper/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  mesonFlags = [
> +    # TODO: https://github.com/NixOS/nixpkgs/issues/36468
> +    "-Dc_args=-I${glib.dev}/include/gio-unix-2.0"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin $out/nobin

Ideally we could just wrap the `com.github.rafostar.Clapper` binary, but this doesn't work because the original binary ends up with the name `.com.github.rafostar.Clapper-wrapped`. This is a problem because the binary reads `argv[0]` to determine which path it should use to find the package's, and thus looks for files in the wrong path: `../share/.com.github.rafostar.Clapper-wrapped/` which does not exist: https://paste.debian.net/1205618/

Thus we have to ensure the `com.github.rafostar.Clapper` retains its name, which we do by moving it to its own directory, `nobin/`.

Alternatively, I tried wrapping `com.github.rafostar.Clapper` to a binary named `clapper`, but this then breaks the desktop file: https://github.com/Rafostar/clapper/blob/eb60d036db16719f60be45983f236c5eb878cbe0/data/com.github.rafostar.Clapper.desktop#L7

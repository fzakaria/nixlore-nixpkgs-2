From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscilloscope-terminal: init at pre-release 0.1
Date: Mon, 09 Oct 2023 19:51:53 +0000
Message-ID: <230973.rc1350738298@nixpkgs.nixlore.dev>
In-Reply-To: <230973.patch.160ce95e7568@nixpkgs.nixlore.dev>
References: <230973@nixpkgs.nixlore.dev> <230973.patch.160ce95e7568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230973#discussion_r1350738298
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/oscilloscope-terminal/default.nix b/pkgs/applications/terminal-emulators/oscilloscope-terminal/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace "target_link_libraries(oscilloscope-terminal Threads::Threads SDL2main SDL2 GL)" \
> +                "target_link_libraries(oscilloscope-terminal Threads::Threads SDL2 GL)"
> +
> +    substituteInPlace terminal.cpp --replace "/bin/bash" "${shell}${shell.shellPath}"
> +
> +    substituteInPlace main.hpp --replace "WIDTH   80" "WIDTH   ${toString WIDTH}"

It'd be nice to configure these with environment variables. It'd be nice to suggest this to upstream.

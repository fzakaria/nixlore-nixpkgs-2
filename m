From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscilloscope-terminal: init at pre-release 0.1
Date: Mon, 09 Oct 2023 19:48:51 +0000
Message-ID: <230973.rc1350736379@nixpkgs.nixlore.dev>
In-Reply-To: <230973.patch.160ce95e7568@nixpkgs.nixlore.dev>
References: <230973@nixpkgs.nixlore.dev> <230973.patch.160ce95e7568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230973#discussion_r1350736379
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/oscilloscope-terminal/default.nix b/pkgs/applications/terminal-emulators/oscilloscope-terminal/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ SDL2 ];
> +
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace "target_link_libraries(oscilloscope-terminal Threads::Threads SDL2main SDL2 GL)" \

Have you talked with upstream about it?

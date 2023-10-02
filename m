From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-x: init at v2023.10.06
Date: Mon, 02 Oct 2023 17:56:37 +0000
Message-ID: <258301.rc1342990395@nixpkgs.nixlore.dev>
In-Reply-To: <258301.rc1342901213@nixpkgs.nixlore.dev>
References: <258301@nixpkgs.nixlore.dev> <258301.rc1342901213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258301#discussion_r1342990395
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dosbox-x/default.nix b/pkgs/applications/emulators/dosbox-x/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    glib
> +    libpcap
> +    libpng
> +    libslirp
> +    libXext
> +    libxkbfile
> +    libXrandr
> +    nasm

I see that it's checking for NASM and warning when it's not found, but if it's just for manually compiling optional stuff for the devs (for example the copy of MASTER.LIB in ref), and it's not used in the actual build, then no point in pulling it in. If someone wants to assemble examples or smth, then just `nix-shell -p nasm` & `nix-build -A dosbox-x.src` or `git clone`.

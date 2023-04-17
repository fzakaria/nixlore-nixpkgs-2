From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Mon, 17 Apr 2023 12:32:51 +0000
Message-ID: <226218.rc1168615540@nixpkgs.nixlore.dev>
In-Reply-To: <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1168615540
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -1,11 +1,71 @@
> [...]
> +, libxkbcommon
> +, wayland # for the "wayland" --with-gui option
> +, SDL2 # for the "sdl" --with-gui option
> +# List of typing engines, the default list enables compiling all of the
> +# available ones, as recorded on release 3.9.3
> +, typeEnginesChoices ? {
> +  xcore = true;
> +  xft = true;

Do these make sense without Xorg or should they be `!withX11`?

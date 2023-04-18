From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Tue, 18 Apr 2023 15:06:34 +0000
Message-ID: <226218.rc1170181250@nixpkgs.nixlore.dev>
In-Reply-To: <226218.rc1170091202@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.rc1170091202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1170181250
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -1,14 +1,101 @@
> [...]
> +    "mlterm"
> +  else if enableGuis.wayland then
> +    "mlterm-wl"
> +  else if enableGuis.sdl2 then
> +    "mlterm-sdl2"
> +  else
> +    throw "mlterm: couldn't figure out what desktopBinary to use."
> +  )

> Could perhaps set meta.mainProgram too.

Great idea!

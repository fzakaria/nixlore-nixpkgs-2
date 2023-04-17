From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Mon, 17 Apr 2023 12:33:28 +0000
Message-ID: <226218.rc1168616868@nixpkgs.nixlore.dev>
In-Reply-To: <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1168616868
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -1,11 +1,71 @@
> [...]
> +, imagelibChoice ? "gdk-pixbuf" # or mlimgloader depending on your bugs of choice
> +, gdk-pixbuf
> +, gtk3
> +, gtk ? gtk3
> +# List of gui libraries to use. According to `./configure --help` ran on
> +# release 3.9.3, options are: (xlib|win32|fb|quartz|console|wayland|sdl2|beos)
> +, guiChoices ? {
> +  xlib = true;

```suggestion
  xlib = withX11;
```

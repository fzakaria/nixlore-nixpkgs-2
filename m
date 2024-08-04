From: "no1melman" <no1melman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alacritty: startup fails with `Could not create EGL display object`
Date: Sun, 04 Aug 2024 12:24:24 +0000
Message-ID: <122671.c2267524948@nixpkgs.nixlore.dev>
In-Reply-To: <122671@nixpkgs.nixlore.dev>
References: <122671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122671#issuecomment-2267524948
X-GitHub-Login: no1melman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have found a way around this which does not require nixGL, which I find preferable because I'd rather use the nvidia package files which are shipped with my operating system (archlinux). It seems it's as simple as setting `__EGL_VENDOR_LIBRARY_DIRS` to point to the directory where the OS installs the EGL vendor files. On arch these files don't include the full name of the `.so` files, and so `LD_LIBRARY_PATH` needs to be set as well so alacritty can find them.
> 
> From there I have alacritty configured to start my shell, but I don't want those environment variables (especially `LD_LIBRARY_PATH`) to leak in, so I have a small wrapper around my shell to unset the variables within alacritty.
> 
> The whole thing looks like this:
> 
> ```
>   shellEntrypoint = pkgs.writeShellScript "alacritty-shell-entrypoint" ''
>     unset LD_LIBRARY_PATH
>     unset __EGL_VENDOR_LIBRARY_DIRS
>     exec "${zsh}/bin/zsh" "$@"
>   '';
> 
>   alacritty = pkgs.writeShellScriptBin "alacritty" ''
>     # the values here are archlinux specific, you'll need to find the correct ones for your OS
>     export LD_LIBRARY_PATH=/usr/lib
>     export __EGL_VENDOR_LIBRARY_DIRS=/usr/share/glvnd/egl_vendor.d
> 
>     exec ${pkgs.alacritty}/bin/alacritty \
>       --config-file ${configFile} \
>       -e "${shellEntrypoint}"
>   '';
> ```

How does this look in a proper configuration, in my home.nix I got

```nix
{ config, pkgs, userSettings, ... }

{
  home.packages = with pkgs; [
    alacritty
  ];

  imports = [
    ./programs/alacritty.nix
  ];
}
```

How do I incorporate what you've done into the `alacritty.nix`?

I'm using flakes and home manager

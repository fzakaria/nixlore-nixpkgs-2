From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox fails to load cursors on Wayland
Date: Fri, 16 Aug 2024 20:22:06 +0000
Message-ID: <207339.c2294178316@nixpkgs.nixlore.dev>
In-Reply-To: <207339@nixpkgs.nixlore.dev>
References: <207339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207339#issuecomment-2294178316
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I looked into the [home-manager module](https://github.com/nix-community/home-manager/blob/master/modules/config/home-cursor.nix) and it has all these compatibility options in mind.
>
> This should set the correct cursor in all use cases:
>
> ```
>     home-manager.users.username.home.pointerCursor = {
>           gtk.enable = true;
>           x11.enable = true;
>           package = pkgs.bibata-cursors;
>           name = "Bibata-Modern-Amber";
>           size = 28;
>         };
> ```
>
> It solved all cursor issues for me (i had 2 distinct ones - mozilla and wayland desktop).

This did not work at all for me, maybe because I installed firefox using programs.firefox.enable?

> I encountered similiar issues with Chrome/Electron/WebKitGTK apps (cursor fall back to some kind of default X cursors instead of using DE theme). The solution I found (before discovering this issue) is to symlink the cursor theme to one of the `$XCURSOR_PATH` as `default`.
>
> A more NixOS way is to add this package (e.g. `users.users.<name>.packages`):
>
> ```nix
>       (pkgs.runCommandLocal "breeze-cursors-fix" {} ''
>         dir=$out/share/icons
>         mkdir -p $dir
>         ln -s ${breeze-qt5}/share/icons/breeze_cursors $dir/default
>       '')
> ```
>
> (Swap Breeze with any theme you prefer)

I changed `breeze-qt5` to `kdePackages.breeze` (I am using Plasma 6) and added this to `environment.systemPackages`, and it seems to have fixed the cursor issue with other programs such as Steam, but not for Firefox. It is super annoying because not only does Firefox not respect my theme, it enlarges the cursor.

From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create a libretro maintainers team?
Date: Sat, 27 Nov 2021 18:41:07 +0000
Message-ID: <146402.c980783049@nixpkgs.nixlore.dev>
In-Reply-To: <146402@nixpkgs.nixlore.dev>
References: <146402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146402#issuecomment-980783049
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Installing assets requires mutating retroarch.cfg. So it basically it leaves an important part of the application to be finalized at runtime -- without this there is no UI!

Yeah, this sure is annoying. I hope that having a module and having some option like `program.retroarch.theme` or something can fix this issue properly. However, it is not that bad: at least RetroArch correctly points up that the assets are missing at startup and guides the user what needs to be done to fix the missing assets.

> The program install prefix is stored there multiple times. It means keeping the file in $HOME breaks after a while as Nix store paths get garbage collected. And for non-NixOS / flatpak, where no paths will be garbage collected, you still cannot share retroarch.cfg across systems due to the install prefix being leaked he

You're probably referring to those two options:
```
$ cat .config/retroarch/retroarch.cfg | fgrep /nix/store
libretro_directory = "/nix/store/4l3q897h2hwqw382b852j1l0x6dnyn6l-retroarch-1.9.13.2/lib/"
libretro_info_path = "/nix/store/kiycxa1dd6pq9v1rahi8llq53bryj5mm-retroarch-bare-1.9.13.2/share/libretro/info/"
```

After https://github.com/NixOS/nixpkgs/pull/146714/ this shouldn't be an issue anymore. They're essentially read-only options since whatever you set on those options are ignored at RetroArch startup and are overwritten with the (correct) defaults. So no more issues with it pointing to the old values and a GC trigger removing it, broken your configuration until you fix the config file.

> Gampad user data is stored there. That's user data, it belongs somewhere in $HOME ($XDG_DATA_DIR?). This is in conflict with the other use of the file, like where the program is installed and where its resource/asset files are.

I also think having a module `programs.retroarch` with the option to configure anything (including the gamepad) should fix this issue.

> To sum up, the file should be split in at least two separate files: one read-only part for the application (or simply build in sane defaults[1] and one mutable user configuration part to keep in $HOME.
> I think I saw an upstream issue about this.

Yeah, this would be great. The patch on https://github.com/NixOS/nixpkgs/pull/146714 is not big, however it is kinda fragile (this is why I tried to document it as much as possible). Having upstream separating its concerns correctly would be better to avoid unnecessary patching.

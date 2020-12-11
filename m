From: "pinkisemils" <pinkisemils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam can't run Cyberpunk 2077 via Proton 5.13 (even though it should)
Date: Fri, 11 Dec 2020 21:23:11 +0000
Message-ID: <106571.c743433857@nixpkgs.nixlore.dev>
In-Reply-To: <106571@nixpkgs.nixlore.dev>
References: <106571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106571#issuecomment-743433857
X-GitHub-Login: pinkisemils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The game can be launched by installing Steam via flatpak. You can enable flatpak via `services.flatpak.enable = true;` in your `configuration.nix`.
```bash
flatpak install com.valvesoftware.Steam.CompatibilityTool.Proton com.valvesoftware.Steam
```

You have to use flatpak to run steam, so might want to move over your steam library to the flatpacked Steam 
```bash
mv ~/.local/share/Steam/steamapps/ ~/.var/app/com.valvesoftware.Steam/data/Steam/steamapps/ 
```

By default, steam will try to use it's own Proton runtime, but to this doesn't work on flatpak. You have to select the community runtime, which does work.

And users with AMD GPUs can overcome some graphics bugs by using a `mesa-git` [extension](https://gitlab.com/freedesktop-sdk/freedesktop-sdk/-/wikis/Mesa-git). Once set up, you should be able to see *actual textures* on human models in the game if you run the steam flatpak like this `FLATPAK_GL_DRIVERS=mesa-git flatpak run com.valvesoftware.Steam`.

Don't try and rebuild the mesa in nixpkgs, as that isn't used by flatpaks, and running the latest proton versions natively just won't work without some extra development effort.

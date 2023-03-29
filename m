From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] activitywatch: init at 0.12.2
Date: Wed, 29 Mar 2023 02:31:07 +0000
Message-ID: <202935.c1487860818@nixpkgs.nixlore.dev>
In-Reply-To: <202935@nixpkgs.nixlore.dev>
References: <202935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202935#issuecomment-1487860818
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, so many random hiccups. I decided to create a wrapper for all the different programs that are a part of activitywatch, that simply `symlinkJoin`s them all. The main purpose of this is to both create a single package for users to install, but also a single package for a NixOS module to use in a systemd service.

However, it seems that using `symlinkJoin` doesn't work for `aw-qt`, even though `aw-qt` should search for executables around it starting with `aw-` to load, it seems that it uses the location of the `aw-qt` module, not the executable. 

I'm not sure if it's even worth it to create a single derivation combining all the sub-programs. Should we just direct users to use the NixOS module, or manually add each component to their system packages?

In addition, there's still issues on KDE Plasma where `aw-qt` will fail to start if it's started by systemd or xdg-desktop-autostart before the panel with the system tray is loaded. This might be something requiring an upstream fix though.

P.S. Am I correct in using `qt6Packages.callPackage` here, instead of taking `qt6` as an argument?

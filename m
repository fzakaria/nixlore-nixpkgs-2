From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Badly rendered font for gtk apps on Plasma Wayland
Date: Sat, 25 Jun 2022 05:51:33 +0000
Message-ID: <155291.c1166199585@nixpkgs.nixlore.dev>
In-Reply-To: <155291@nixpkgs.nixlore.dev>
References: <155291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155291#issuecomment-1166199585
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I figured out how to fix this. It seems to happen when `xdg.portal.gtkUsePortal` is `true` and `xdg.portal.extraPortals` does not contain `xdg-desktop-portal-gnome`. In other words, this issue can be fixed either by setting `gtkUsePortal` to `false` or by adding `xdg-desktop-portal-gnome` to `extraPortals`.

I made a tiny NixOS configuration to reproduce the issue. It's very slow to start but it does work. You can run it with:
```sh
$ git clone https://gist.github.com/InternetUnexplorer/10fa2a0ca0f4677f1acdf315a5c19b5e testvm
$ nixos-rebuild build-vm --flake testvm#testvm && result/bin/run-nixos-vm
```
Once you're at the desktop, click on the Application Launcher, search for Contrast, and run it.

You can comment/uncomment lines 10/11 of `flake.nix` to see that the above combination is broken and the others work. Don't forget to delete `nixos.qcow2` between runs to make sure you're getting a completely fresh environment!

| Broken
|---|
|![broken](https://user-images.githubusercontent.com/19176616/175760158-d17be64f-64c6-4647-8e56-e1f0d1a9e4a3.png)|

|Fixed|
|---|
|![working](https://user-images.githubusercontent.com/19176616/175760574-9bfb66be-67db-4cea-ac58-df07d375cc75.png)|

Should I make a PR to add `xdg-desktop-portal-gnome` to `extraPortals` whenever `gtkUsePortal` is enabled?

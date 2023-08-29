From: "SayantanRC" <SayantanRC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nautilus-data
Date: Tue, 29 Aug 2023 14:41:32 +0000
Message-ID: <251437.c1697582264@nixpkgs.nixlore.dev>
In-Reply-To: <251437@nixpkgs.nixlore.dev>
References: <251437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251437#issuecomment-1697582264
X-GitHub-Login: SayantanRC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FIX! (tested in NixOS 23.05, GNOME 44.2, DING extension version 56)

We need to add the following in the configs:
1. Install `gjs`
   ```
   environment.systemPackages = with pkgs; [
     gjs
   ];
   ```
2. Expose schema of nautilus
   ```
   services.xserver.desktopManager.gnome.extraGSettingsOverridePackages = with pkgs; [
     gnome.nautilus
     #gnome.mutter # should not be needed
     #gtk4 # should not be needed
   ];
   ```
3. Logout and log back in. Enable the extension manually. For some reason, home-manager configs cannot enable the extension using `dconf.settings`.

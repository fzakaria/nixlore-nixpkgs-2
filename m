From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to render any project in Kdenlive
Date: Mon, 20 Sep 2021 13:09:12 +0000
Message-ID: <120315.c922912233@nixpkgs.nixlore.dev>
In-Reply-To: <120315@nixpkgs.nixlore.dev>
References: <120315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120315#issuecomment-922912233
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, concerning my `configure.nix`, I don't think I have anything crazy. I'm just running `pipewire` instead of pulseaudio (but this is quite recent, I was running pulseaudio when I first reported the bug). I'm running KDE Plasma5, I have `phononBackend = "vlc"` and some opengl stuff:

```
  # Enable the KDE Desktop Environment.
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;

  # Use vlc backend instead of gstreamer to have access to pdf in okular
  services.xserver.desktopManager.plasma5.phononBackend = "vlc";

  hardware.opengl.enable = true;
  hardware.opengl.extraPackages = with pkgs; [ intel-ocl ];
  hardware.opengl.driSupport32Bit = true;
  hardware.enableRedistributableFirmware = true;
  hardware.cpu.intel.updateMicrocode = true;
```

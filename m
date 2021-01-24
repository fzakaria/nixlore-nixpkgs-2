From: "ishan9299" <ishan9299@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM doesn't show the wayland session when logging in.
Date: Sun, 24 Jan 2021 11:31:58 +0000
Message-ID: <110288.c766332602@nixpkgs.nixlore.dev>
In-Reply-To: <110288@nixpkgs.nixlore.dev>
References: <110288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110288#issuecomment-766332602
X-GitHub-Login: ishan9299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried some things  
```nix
  services = {
    xserver = {
      enable = true;
      layout = "us"; # keyboard layout
      # Enable GDM
      displayManager = {
        lightdm.enable = false;
        defaultSession = "sway";
        gdm.enable = true;
        gdm.debug = true;
        gdm.wayland = true;
      };
      desktopManager = {
        gnome3.enable = true;
        xterm.enable = false;
      };
      # Enable TouchInputs
      libinput.enable = true;
    };
    gnome3 = {
      # gnome-remote-desktop.enable = true;
      gnome-keyring.enable = true;
      sushi.enable = true;
      gnome-user-share.enable = true;
      core-shell.enable = true;
    };
  };
```
Inshort I added sway as the default session for gdm but sway doesn't show up. The logs above complain about missing session files `/run/gdm/.config/gnome-session/sessions/gnome.session` maybe this is the reason?

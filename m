From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Font rendering issue on Brave/Chromium on nixos unstable
Date: Fri, 24 Feb 2023 09:42:57 +0000
Message-ID: <207984.c1443363716@nixpkgs.nixlore.dev>
In-Reply-To: <207984@nixpkgs.nixlore.dev>
References: <207984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207984#issuecomment-1443363716
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not seeing this issue if I compare Firefox and Brave on my 4K HIDPI display with NixOS 22.11. Here's my config (with Hyprland Wayland WM):
```
# .nix
nixpkgs.config.allowUnfree = true;
services.xserver.videoDrivers = [ "nvidia" ]; # Wayland
hardware.opengl.enable = true;

hardware.video.hidpi.enable = true;
fonts.fonts = with pkgs; [
  noto-fonts
  noto-fonts-emoji
];
```
(I'm not using XWayland)

**Edit: check below for NixOS 23.xx**

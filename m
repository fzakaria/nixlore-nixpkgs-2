From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom screen sharing on Gnome wayland
Date: Thu, 05 Oct 2023 20:44:42 +0000
Message-ID: <107233.c1749615453@nixpkgs.nixlore.dev>
In-Reply-To: <107233@nixpkgs.nixlore.dev>
References: <107233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107233#issuecomment-1749615453
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discovered a couple of issues with the sway one in NixOS 23.05 (looks like there were some commits that may have addressed this in master). First the systemd user environment is missing key info it needs
```
systemctl --user import-environment XDG_CURRENT_DESKTOP WAYLAND_DISPLAY
```
and the `sway` module in nixpkgs should be setting
```
xdg.portal.wlr.enable = true
```
and you need to enable it
```
xdg.portal.enable = true;
```
With all this, I get the option, and I can select a window or desktop to share. The share is all line noise though.

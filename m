From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Waybar: remove waybar-hyprland
Date: Thu, 24 Aug 2023 06:26:26 +0000
Message-ID: <250551.c1691076591@nixpkgs.nixlore.dev>
In-Reply-To: <250551@nixpkgs.nixlore.dev>
References: <250551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250551#issuecomment-1691076591
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@khaneliman 

This removal breaks wlr/workspaces on Hyprland, which depends on experimental features that were enabled by waybar-hyprland. I believe we should implement a waybar-experimental (which is just waybar with experimental patches enabled) for those who share a wlr/workspaces based configuration inbetween wlroots compositors.

edit: this breaks wlr/workspaces entirely 
```bash
[warning] module wlr/workspaces: Unknown module: wlr/workspaces
```

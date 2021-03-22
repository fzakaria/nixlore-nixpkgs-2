From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma5: make it run using systemd and wayland
Date: Mon, 22 Mar 2021 12:52:01 +0000
Message-ID: <117102.c804036862@nixpkgs.nixlore.dev>
In-Reply-To: <117102@nixpkgs.nixlore.dev>
References: <117102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117102#issuecomment-804036862
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tried without using systemd to manage the session, but with this PR and a single line of config, you can run a KDE wayland session:

```
services.xserver.displayManager.sddm.settings.Wayland.SessionDir =
  "${pkgs.plasma5Packages.plasma-workspace}/share/wayland-sessions";
 ```

I haven't looked at the proper way to add the session file so this is the quick and dirty. But it works.

Couple of things that don't:
1. the pager is blank
2. notifications steal focus (which is a pain...)
3. and of course, I need to find alternatives to `xmodmap` and `xcape` 

Otherwise it looks pretty solid.

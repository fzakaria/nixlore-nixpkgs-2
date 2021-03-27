From: "matrss" <matrss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma5: make it run using systemd and wayland
Date: Sat, 27 Mar 2021 10:41:43 +0000
Message-ID: <117102.c808709522@nixpkgs.nixlore.dev>
In-Reply-To: <117102@nixpkgs.nixlore.dev>
References: <117102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117102#issuecomment-808709522
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't looked at the proper way to add the session file so this is the quick and dirty. But it works.

I currently have the following in my config:
```nix
services.xserver.displayManager.sessionPackages = [
    (pkgs.plasma-workspace.overrideAttrs
      (old: { passthru.providedSessions = [ "plasmawayland" ]; }))
  ];
```
Still a bit hacky I guess, but it should not make any other sessions unavailable...

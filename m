From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Sat, 29 Apr 2023 21:48:38 +0000
Message-ID: <160923.c1528880131@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-1528880131
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So is this why links from Discord open in Chrome instead of my default browser? thinking

I'm having a similar but with `joplin-desktop` and in my case `Chromium` is launched instead despite not even being mentioned in XDG outputs (see below).

I have enabled `xdg.portal` in nixos-22.11 though:

```
  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };
```

`Chromium` is not even among the default http/https handlers:

```
% nix-shell --pure -p glib
$ gio mime x-scheme-handler/https
Default application for ?x-scheme-handler/https?: userapp-Firefox-IN1NE1.desktop
Registered applications:
	userapp-Firefox-IN1NE1.desktop
	google-chrome.desktop
Recommended applications:
	userapp-Firefox-IN1NE1.desktop
	google-chrome.desktop

$ gio mime x-scheme-handler/http
Default application for ?x-scheme-handler/http?: userapp-Firefox-IN1NE1.desktop
Registered applications:
	userapp-Firefox-IN1NE1.desktop
	google-chrome.desktop
Recommended applications:
	userapp-Firefox-IN1NE1.desktop
	google-chrome.desktop
```

Using `gio open http://` opens a new Firefox window, as does `https://`...

Awfully confused about this. :thinking:

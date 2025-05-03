From: "nikolayli" <nikolayli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.xserver` naming is confusing
Date: Sat, 03 May 2025 09:38:36 +0000
Message-ID: <94799.c2848542836@nixpkgs.nixlore.dev>
In-Reply-To: <94799@nixpkgs.nixlore.dev>
References: <94799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94799#issuecomment-2848542836
X-GitHub-Login: nikolayli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Decided to switch from Arch to NixOS (why not). I write in the configuration file (not sure of the syntax) (2 days on NixOS):
```nix
programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
};
```

Naturally, Sway does not start. I decide to put WM or DE on X11, having commented out the line:
```nix
# Enable the X11 windowing system.
services.xserver.enable = true;
```

But surprisingly, Sway starts.
```bash
[niko@nixos:~]$ echo $XDG_SESSION_TYPE
wayland
```

Yes, we realize that sometimes we have dependencies in Wayland on X. But the choice of the name and especially the comment on this line is horrible. How? How is a person supposed to figure this out by having in the configuration file?
```nix
# Enable the X11 windowing system.
services.xserver.enable = true;
```

Perhaps the bare minimum is to do at least this:
```nix
# Enable the X11 and/or Wayland windowing system.
services.xserver.enable = true;
```

Of course this is not a solution to the problem.

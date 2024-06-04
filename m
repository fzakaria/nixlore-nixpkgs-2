From: "librephoenix" <librephoenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nwg-launchers: no icons shown
Date: Tue, 04 Jun 2024 20:00:01 +0000
Message-ID: <152761.c2148319712@nixpkgs.nixlore.dev>
In-Reply-To: <152761@nixpkgs.nixlore.dev>
References: <152761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152761#issuecomment-2148319712
X-GitHub-Login: librephoenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made a discovery when analyzing environment variables, since most icons appeared for me when running nwggrid from waybar, whereas elsewhere (from shell or hyprland keybind), many of the icons wouldn't show.

Adding on to the librsvg discussion mentioned earlier in this thread, the (probably incomplete) workaround for this, is running the command with GDK_PIXBUF_MODULE_FILE set to the proper librsvg loaders.cache file. This fixed (most of) this issue for me (on nixos-unstable branch).  Here's my config snippet if it helps anyone:
```
home.packages = with pkgs; [
    nwggrid
    (pkgs.writeScriptBin "nwggrid-wrapper" ''
      #!/bin/sh
      GDK_PIXBUF_MODULE_FILE=${pkgs.librsvg}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache nwggrid
    '')
];
```
Then, just call `nwggrid-wrapper` instead of `nwggrid`

*If any of the version numbers change, the above config snippet might not be plug and play.

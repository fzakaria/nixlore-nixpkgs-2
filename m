From: "cmr-a" <cmr-a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox stutters when not set as default browser
Date: Sun, 18 Apr 2021 23:41:06 +0000
Message-ID: <94502.c822086603@nixpkgs.nixlore.dev>
In-Reply-To: <94502@nixpkgs.nixlore.dev>
References: <94502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94502#issuecomment-822086603
X-GitHub-Login: cmr-a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this issue as well (running on gnome3, both X11 and Wayland). 

I found that when the freeze happens Firefox runs `xdg-settings check default-web-browser firefox.desktop`, and then it blocks for about 1 second waiting to read from the stdout pipe. 

The code that does this check when running on Gnome is [here](https://searchfox.org/mozilla-central/rev/2f49e1c389c970d1b97120a928ff1c59c62b2caa/browser/components/shell/nsGNOMEShellService.cpp#199).

The code only runs xdg-settings if Firefox is running as a snap, which is determined by checking if the SNAP_NAME env var is set to "firefox". I tried removing SNAP_NAME from the Firefox environment, and this stopped any calls being made to xdg-settings. This is one possible workaround but I don't know if it will break something else.

I tried setting "browser.shell.checkDefaultBrowser" to false in about:config, which should stop Firefox from performing the default browser check on startup. However, this did not seem to work. Possibly related https://github.com/NixOS/nixpkgs/issues/65679 .

I found that xdg-settings is calling xdg-mime, and this command is very slow on my system:
```
> time xdg-mime query default x-scheme-handler/http
firefox.desktop
xdg-mime query default x-scheme-handler/http  0.50s user 0.47s system 154% cpu 0.625 total
```

I enabled debug logging with XDG_UTILS_DEBUG_LEVEL=2, which shows xdg-mime is searching about 100 files, running grep on each one of them. This is probably why it is slow.

The first file searched is ~/.config/mimeapps.list, which on my system has no entries.

If you open Gnome3 Settings -> Default Applications, then change your default web browser to anything other than Firefox, then change it back to Firefox, entries will be added to ~/.config/mimeapps.list like this:
```
[Added Associations]
x-scheme-handler/http=firefox.desktop;
text/html=firefox.desktop;
application/xhtml+xml=firefox.desktop;
x-scheme-handler/https=firefox.desktop;

[Default Applications]
x-scheme-handler/http=firefox.desktop
text/html=firefox.desktop
application/xhtml+xml=firefox.desktop
x-scheme-handler/https=firefox.desktop
```
After doing this, xdg-mime completes in 0.01 seconds, and the freezes in Firefox are gone.

To reproduce this issue I suggest deleting ~/.config/mimeapps.list then checking how long `xdg-mime query default x-scheme-handler/http` takes to complete.

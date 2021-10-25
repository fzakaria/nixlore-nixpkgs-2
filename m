From: "rambip" <rambip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 41 starts in X11 by default
Date: Mon, 25 Oct 2021 19:26:34 +0000
Message-ID: <142882.c951238258@nixpkgs.nixlore.dev>
In-Reply-To: <142882@nixpkgs.nixlore.dev>
References: <142882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142882#issuecomment-951238258
X-GitHub-Login: rambip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar issue with gnome40:
`loginctl show-session 2 -p type` gives me "x11" instead of wayland.
I start my sesion with lightdm, I changed nothing in the config except activating gnome.
I get a few errors in my gnome logs:
```
Condition check resulted in GNOME Shell on Wayland being skipped.
Condition check resulted in GNOME Shell on Wayland being skipped.
org.gnome. Shell@wayland.service: Skipped due to exec-condition'.
org.gnome. Shell@wayland.service: Control process exited, code=exited, status=2/INVALIDARGUMENT
```

When I start gnome-session --builtin with XDG_SESSION_TYPE=wayland, everything works except Xwayland.

Here is my log:
https://pastebin.com/bBiirgsF

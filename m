From: "dariof4" <dariof4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nyxt: 2.2.4 -> 3.1.0
Date: Tue, 06 Jun 2023 16:56:07 +0000
Message-ID: <235095.c1579132799@nixpkgs.nixlore.dev>
In-Reply-To: <235095@nixpkgs.nixlore.dev>
References: <235095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235095#issuecomment-1579132799
X-GitHub-Login: dariof4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was just playing around with this PR, and everything runs great, but I realised that I get a lot of warnings in the console about portals:
> 
> ```
> (WebKitWebProcess:2): Gdk-WARNING **: 10:13:29.316: Failed to read portal settings: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: No such interface “org.freedesktop.portal.Settings” on object at path /org/freedesktop/portal/desktop
> ```
> 
> And noticed that the portal location is pointing to `/org/freedeskop/portal/desktop` rather than a store location. You should be able to reproduce this by fullscreening a video, the browser should attempt to use portals to inhibit sleep.
> 
> Is this an issue on my side that I don't have the right desktop portal installed, or should this point to a store path?
> 
> Thanks for all the great work!

I unfortunately can't reproduce :(, are you using wayland or x11? And what gpu drivers are you using? (I'm using X11 with the proprietary nvidia drivers on a laptop)
In the meantime I found out about a few other issues:

1. Copy/Paste doesn't work since `(uiop:run-program "PROGRAM" :output :string)` tries to create `/build` for some reason, unless Nyxt is compiled with `asdf:make` or `asdf:operate :program-op` :shrug: I also had to add `xclip` to `PATH` with `makeWrapper`.

2. If you're using nvidia drivers videos don't work unless `WEBKIT_DISABLE_COMPOSITING_MODE` is set to `1`, this seems to be a webkitgtk issues though since ephiphany has the same problem.
see #221102 and #32580

I updated the branch with the fix for copy/pasting, and I set the `--dynamic-space-size` flag for sbcl (though this might be better in a separate pr?).

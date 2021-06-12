From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox on nixos-21-05: Tabs immediatly crash
Date: Sat, 12 Jun 2021 19:56:37 +0000
Message-ID: <126602.c860101401@nixpkgs.nixlore.dev>
In-Reply-To: <126602@nixpkgs.nixlore.dev>
References: <126602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126602#issuecomment-860101401
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like setting `gfx.webrender.all` to false does not disable WebRender — see https://bugzilla.mozilla.org/show_bug.cgi?id=1585091:

> `gfx.webrender.all` == set all required prefs: enable WR and on Linux also force-enable OpenGL layers
> `gfx.webrender.all.qualified` (hidden pref) == enable WR by default on qualified systems
> `gfx.webrender.enabled` == enable WR (won't work on Linux unless `layers.acceleration.force-enabled` is set to true)
> `gfx.webrender.force-disabled` == force-disable
>
> So you can either set `gfx.webrender.all.qualified`=false (hidden pref) or `gfx.webrender.force-disabled`=true.

Tested on my system, and setting `gfx.webrender.force-disabled` to true actually switches compositing (as reported by `about:support`) from WebRender to Basic.

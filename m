From: "neumantm" <neumantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox on nixos-21-05: Tabs immediatly crash
Date: Sun, 13 Jun 2021 18:14:03 +0000
Message-ID: <126602.c860250357@nixpkgs.nixlore.dev>
In-Reply-To: <126602@nixpkgs.nixlore.dev>
References: <126602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126602#issuecomment-860250357
X-GitHub-Login: neumantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like setting `gfx.webrender.all` to false does not disable WebRender — see https://bugzilla.mozilla.org/show_bug.cgi?id=1585091:

ok.

> So you can either set `gfx.webrender.all.qualified`=false (hidden pref) or `gfx.webrender.force-disabled`=true.

Yes, with `gfx.webrender.force-disabled=true` i saw that it worked in `about:support`
However it did not fix the bug with crashing tabs for me.
So it looks like WebRender is not the (only) cause.

> ESR likely does not have WebRender support. And disabling it works for you? If so please look for an issue upstream. https://bugzilla.mozilla.org

Yes, ESR shows `Compositing	Basic`. 
As diesabling didn't fix it. I will investigate further and open an issue upstream.

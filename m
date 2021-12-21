From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlroots: 0.14.1 -> 0.15.0
Date: Tue, 21 Dec 2021 19:01:22 +0000
Message-ID: <151234.c999020898@nixpkgs.nixlore.dev>
In-Reply-To: <151234@nixpkgs.nixlore.dev>
References: <151234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151234#issuecomment-999020898
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lovesegfault thanks for your efforts. Unfortunately I do disagree with most of those changes though. Could you provide a rationale for them (i.e. is there also a use-case in or outside Nixpkgs that requires this degree of customization)?

There are new things using `wlroots` being released all the time, I think it makes sense to let other drvs easily customize `wlroots`. In particular, the Qubes folks have been doing work on making a lot of the currently built-in components of wlroots optional, and it'd be cool if Nix was an easy was of experimenting with that.

Mostly, I just see `wlroots` as a flexible library, and want to make sure it's easy to express that flexibility in nix.

> I'd just keep enabling all features for now and only introduce such options when there's a need for them (to keep unnecessary complexity to a minimum).

That's fair enough, as I said I'm absolutely fine with dropping my commits, I just had them ready and wanted them to be outside of my local checkout in case there was interest. We could just revisit this when someone opens an issue for this.

> I'm also against setting options to their defaults (`"-Dexamples=true"` and `"-Dxcb-errors=enabled"`). And if we want to make the backends and renderers configurable they should default to `[ "auto" ]` (or e.g. `null`) - i.e. all enabled).

I feel mixed about this, IMHO if we have code to install examples (which we do) we should be manually saying "please build examples" to prevent this from silently breaking if examples ever default to false. Likewise, if we're going through the trouble of bringing in xcb-errors as a dependency (which we are) we should also be making sure it's being used by enabling it. I mostly fear a scenario where their build system decides it will look for xcb-errors differently, won't find ours, and the build will start to happen without xcb-errors silently (as opposed to erroring if the feature was manually enabled).
 
> This is just my personal opinion though and it's up for debate ;)

I think we should revert/drop my commits for now, once this lands I'm happy to place them in a new/separate PR and further discussion can happen there. I probably should have done that to begin with :)

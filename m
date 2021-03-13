From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Sat, 13 Mar 2021 01:19:32 +0000
Message-ID: <108414.c797840865@nixpkgs.nixlore.dev>
In-Reply-To: <108414@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#issuecomment-797840865
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is not clear to me what pk is and how it would disambiguate the extensions (in the code, pk seems to refer to GNOME version but the name is still unclear).

Yeah sorry about that, I should have written it better. `pk` is a counting and unique index given to every extension. You find it in the URL of every extension's site. The confusing thing is that extension *versions* have a field called `pk` as well in the search results.

> In some cases, we might even not want to expose the duplicates by a human readable name, since many of those are long abandoned extensions that now live as forks. UUIDs might be sufficient to access them if someone really wants to.

That is true. But in other cases, there are multiple independent and maintained extensions with the same name (for example `system-monitor`).

> Also, it would be nice to flesh out how the custom packaging fits into this a bit more.

I can try to do this. But my idea was to simply do something like `gnome36Extensions = lib.recurseIntoAttrs (produceExtensions "36") // { gsconnect = …; }`, there's nothing special about that.

> And I am still not sure about having separate gnomeXYExtensions rather than just exposing the latest (since we don’t want to have multiple GNOME Shell versions in Nixpkgs).

My motivation for this is twofold: There may be differences between the packaged shell extensions and the nixpkgs Gnome shell. For example, when using the unstable shell on a release. In my case, I'm on Arch Linux and don't use the Gnome of nixpkgs at all (although I'll admit that's a very niche use case).

The more important pain point though is that Gnome shell major bumps are rough. In the time around the update, few extensions are updated. If we filter all extensions that haven't updated yet, this means that users' config might not build once unstable bumped the version. Sometimes, older extensions work just fine so there should be a possibility to access them either way.

I propose adding `gnomeExtensions` as an alias to the currently matching extensions set. An alternative would be to simply package *all* the gnome extensions, unfiltered. I experimented with setting all of those that aren't up to date as "broken", but it wasn't a really pleasant experience.

> And custom packages will not be compatible with that scheme either.

That is a very good point. It would work by adding the name in the override for every shell version that it supports. But that's not pretty indeed. I'll have to think about this some more

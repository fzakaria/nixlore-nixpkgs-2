From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Mon, 28 Feb 2022 15:39:50 +0000
Message-ID: <161003.c1054384412@nixpkgs.nixlore.dev>
In-Reply-To: <161003@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#issuecomment-1054384412
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, it depends on all the apps that have registered UTI. The first in the list is often one defined by Apple probably. We don't have to go with the entire list, that's just to make inspecting things easier. I don't think we'll be able to find a more official conversion from MIME to UTI than the one by Apple. The impurity doesn't seem like a deal breaker to me, we could just prevent these app derivations from being cached so plists generated on older systems with a less complete UTI database don't get used on newer systems.

For any app that isn’t already installed, I don’t think that will work. There’s a circular dependency. To get something out of the database, you have to install the app, but to install the app, you have to build it first, but to build it, you need information from the installed app.

> And if it's really important, we could pre-generate the entire mapping based on whatever's the current list of official MIME types from IANA and maybe some common extra ones like video/x-matroska.

I had a similar idea, but I was thinking of using the [freedesktop.org shared-mime-info][1] database instead. It’s what Linux uses for desktop items, and they’ve already done most of the work (specifying file extensions and descriptions in various languages). The only thing it lacks is UTI mapping for “conforms to”, but a heuristic is probably good enough for that (e.g., `text/*` should probably conform to `public.plain-text`).

[1]: https://www.freedesktop.org/wiki/Specifications/shared-mime-info-spec/

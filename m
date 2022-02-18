From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Add xdg-utils/bin to PATH
Date: Fri, 18 Feb 2022 19:28:27 +0000
Message-ID: <160462.c1045061935@nixpkgs.nixlore.dev>
In-Reply-To: <160462@nixpkgs.nixlore.dev>
References: <160462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160462#issuecomment-1045061935
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to make sure I understood correctly, it's a reasoning based on the "ugh, that'll be so much work" rationale, rather than something else?

No, sorry, I was lazy and explained it too briefly. We really should open a dedicated issue for this (if there isn't already one but from a quick search before writing my previous comment I didn't find one). If someone has time and motivation that'd be great.

I meant that it's more of a system dependency (something that the desktop environment provides). @jtojnar explained it really well (and better than I could have as I lack some knowledge in that area - I even considered pinging you but didn't dare to bother you with it unless we have a dedicated issue for it), thanks a lot for that! :)
I fully agree that this should be documented and ideally even covered via a NixOS module. That be much better than the current approach of patching popular packages (apart from requiring a lot of effort such fixes will often be incomplete and the implementations will often diverge - and at least to me it doesn't feel like the right place to address this issue).

> how do you square that with the hermetically sealed apps part of Nix's philosophy?

There are unfortunately limits. Another interesting view to consider is that xdg-utils alone isn't enough. A web browser will also be required (has to be in `$PATH` too). But we don't want to bundle a browser like Firefox/Chromium as well, right? (And of course the web browser might also require D-Bus, etc.).

> And to be clear, if the maintainer of the package feels this patch is important, I have no issue with it. Again, pragmatism is a core value of Nix.

I'm not keen on this patch tbh. I'm not rejecting it / objecting but I'd much prefer a more general solution (documentation + NixOS module).

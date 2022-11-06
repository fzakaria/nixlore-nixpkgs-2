From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] lispPackagesLite: pure Nix: Common Lisp modules without QuickLisp
Date: Sun, 06 Nov 2022 19:23:53 +0000
Message-ID: <199851.c1304874301@nixpkgs.nixlore.dev>
In-Reply-To: <199851@nixpkgs.nixlore.dev>
References: <199851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199851#issuecomment-1304874301
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think we're in agreement on most of those points. When I say "at Zach's discretion" I mean that factually, not disparagingly. He's clearly been a good steward of the project.

The only point I didn't understand was:

> Nope. As show the scars in _our_ infrastructure, Quicklisp works pretty well even if the deps are mislisted. Well, you need to specify things in ASDF, but this can rely on arbitrary additional methods to ASDF generic functions…

What do you mean about deps being mislisted?

As for the SHA you are right, it's SHA1, though unlike the MD5 it's not of the package itself just the contents. I couldn't figure out what that actually meant--in fact, trying to discover what that SHA1 represented was what led me down this rabbit hole in the first place.

As for this:

> By just entering more information by hand than needs to be entered by hand into quicklisp project list?

Yes, I think we mean the same thing, yes. To some people, this is a feature, to others it's an anti-feature. To be perfectly frank, listing repository and version information was by far the least time consuming part of this. And given the "restrained" pace at which most CL packages are updated (👍), I'd be pretty happy to even just use this alone for my own projects.

For anything mission critical this feels like a more reliable approach than QL (again see the HN thread on this)

Let me emphasize this is just a POC, an exploration. :)

Lastly:

> With consistent testing, though…

Thank you I totally forgot to add that to the TODOs: next on the agenda is exploring registering packages' test suites and running them from within Nix.

(Btw: technically, this approach does two things: rewriting of the actual lisp module implementation, and discarding QL entirely. It seemed like a worthwile avenue to explore, but it is theoretically entirely compatible with fetching sources from QL, as the others do. Which versions are used is orthogonal to the actual implementation of the module system, and I can make "package version overriding" work well enough, it should even be doable entirely from "user land". In fact, that'd be a nice litmus test!)

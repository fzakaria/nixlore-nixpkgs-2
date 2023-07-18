From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Tue, 18 Jul 2023 23:19:53 +0000
Message-ID: <222981.c1641110172@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#issuecomment-1641110172
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately we received very little feedback to this idea. In order to make progress with this we have some options:
1. Open an RFC for file sets, sure to get more attention, but takes a lot of time and effort
2. Try to revive the [`lib.experimental` idea](https://github.com/NixOS/rfcs/pull/82) (with or without an RFC), then merge file set combinators as an experimental feature. I played around a bit with this idea, though it's not trivial and needs a bunch of thought.
3. Merge it (incrementally) anyways, there's no real harm to it since we're not breaking anything. This should require a number of people to review the RFC and approve of it.

Because I think this idea is really sound and useful I would like to go for option 3 so that people can use it without much more delays. Unless there's strong opposition to this, I'll now work towards this.

To start off, I will create a separate PR containing only a minimal version of the file set library with enough functionality to be useful. In particular with these functions: `coerce` (to create file sets, also implicitly), `union`/`unions` (to operate with file sets), `toSource` (to use file sets). All other functions can be added in further PRs

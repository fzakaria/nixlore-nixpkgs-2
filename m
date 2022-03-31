From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elixir and Erlang RELEASE_COOKIE: let's reach consensus on what to do to fix the current mess
Date: Thu, 31 Mar 2022 00:04:42 +0000
Message-ID: <166229.c1083815846@nixpkgs.nixlore.dev>
In-Reply-To: <166229@nixpkgs.nixlore.dev>
References: <166229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166229#issuecomment-1083815846
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had a brief discussion offline with NinjaTrappeur.

The actionable on this item would be to make a PR to document the threat model and our choice.
The default choice of having a cookie is surprising with nix since it could enable any user to access the node (an attacker could get access to the node without being root).

The additional detail that was new to me is that the commands like `pleroma_ctl` don't actually need the "real" cookie to connect, but having a dummy cookie works (I could have sworn that wasn't possible). Probably the best for these commands is to add a wrapper with a dummy cookie.

The last issue we haven't talked about is getting an `iex` shell on the running node. IIRC you need the right cookie to connect. I think though that people who need to get `iex` on a production node working correctly won't be newbies, so we can let them figure it out.

Thank you again for starting the discussion!

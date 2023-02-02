From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: allow overriding disabled packages
Date: Thu, 02 Feb 2023 15:42:17 +0000
Message-ID: <214189.c1413947574@nixpkgs.nixlore.dev>
In-Reply-To: <214189@nixpkgs.nixlore.dev>
References: <214189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214189#issuecomment-1413947574
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There might be, but in this case were already using `extendDerivation`!

So the only thing that should have changed is when that `disabled` check runs, and therefore I'd expect that in the happy path performance would be better (because some `disabled` checks can be omitted, e.g. if we're just splicing through the package), and in the unhappy path (where the check fails), performance might be a bit worse as it won't fail as early.

But OfBorg's eval checks should a 0.88% increase in eval time with this change, so I don't really understand why that would be.

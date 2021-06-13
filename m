From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.attrs: 20.3.0 -> 21.2.0
Date: Sun, 13 Jun 2021 06:45:36 +0000
Message-ID: <126635.c860162715@nixpkgs.nixlore.dev>
In-Reply-To: <126635@nixpkgs.nixlore.dev>
References: <126635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126635#issuecomment-860162715
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @jonringer @FRidh because this is a little unconventional in terms of Python packaging and I would appreciate some feedback. I think this is a better state than just leaving it at `doCheck = false;`, but I'm unsure if there's a better way.

I think this is a clever and better way of achieving the goal of testing

> @roberth suggested on IRC maybe overriding pytest's dep on attrs to set doCheck = false;, but I believe that's a bad idea because then there's a strong possibility of attrs ending up on the Python path multiple times - even though it's "harmless" in this case I don't really want to reason about that.

We do this for `hypothesis`, but I think it's just because another paradigm wasn't common.

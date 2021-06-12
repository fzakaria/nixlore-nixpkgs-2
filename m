From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.attrs: 20.3.0 -> 21.2.0
Date: Sat, 12 Jun 2021 13:34:39 +0000
Message-ID: <126635.c860054381@nixpkgs.nixlore.dev>
In-Reply-To: <126635@nixpkgs.nixlore.dev>
References: <126635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126635#issuecomment-860054381
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you add `pythonImportsCheck` and maybe switch to `pytestCheckHook`?

Yes. The second half is actually... a little bit more convoluted, but I've tried to work around it by using a separate derivation which can depend on both attrs and pytest (since attrs is a dep of pytest, and I can't break the pytest->attrs dep very easily)

cc @jonringer @FRidh because this is a little unconventional in terms of Python packaging and I would appreciate some feedback. I think this is a better state than just leaving it at `doCheck = false;`, but I'm unsure if there's a better way.

@roberth suggested on IRC maybe overriding pytest's dep on attrs to set doCheck = false;, but I _believe_ that's a bad idea because then there's a strong possibility of attrs ending up on the Python path multiple times - even though it's "harmless" in this case I don't really want to reason about that.

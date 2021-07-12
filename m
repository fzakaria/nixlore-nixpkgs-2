From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebar3 not bulding on mac M1 due to failed checks
Date: Mon, 12 Jul 2021 12:45:43 +0000
Message-ID: <130012.c878249454@nixpkgs.nixlore.dev>
In-Reply-To: <130012@nixpkgs.nixlore.dev>
References: <130012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130012#issuecomment-878249454
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for filing the bug!

Given the limited resources of the machines that build the binary cache, I don't think we can expect at this point to have different versions of packages in the binary cache. In this case the "default" version of erlang is 24 that is why rebar3 is available in the cache for that version.
I think in a perfect world, we can have both major versions of erlang building packages when there was a recent transition.

Having had a quick look at the tests, it looks to be some file access problem
https://github.com/erlang/rebar3/blob/master/test/rebar_file_utils_SUITE.erl#L101

I'm sure there could be a way to fix those tests by overriding some of the test phase attributes. We can also potentially disable the tests completely for darwin Aarch64.

Out of curiosity, are you using this on a project that has not done the transition to R24 yet? Is that planned in the future or the project is too big and it won't happen? (just out of curiosity, feel free to ignore those questions if you feel they are too much).

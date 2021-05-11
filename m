From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mix2nix: init at 0.1.2
Date: Tue, 11 May 2021 11:17:33 +0000
Message-ID: <121555.c838295174@nixpkgs.nixlore.dev>
In-Reply-To: <121555@nixpkgs.nixlore.dev>
References: <121555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121555#issuecomment-838295174
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gleber thanks a lot for this clarification. I wonder where the `lib/erlang/lib` stuff comes from then.
I will test tomorrow removing things from the `lib` directory, if only things from the _build directory should be there, I'll add the `default` directory too.
I won't touch the rebar boostrap thing.
The only thing I'm still kind of wondering is if the rebar depencies should still work with the `buildMix`. Something like https://github.com/deadtrickster/ssl_verify_fun.erl, should that be compiled only with buildRebar3 or is it supposed to work with buildMix too?
If it's supposed to work with buildMix, then we have to include a conditional compilation step if there is a rebar.lock file. It's probably easier to just expect the erl stuff to compile with rebar3 at first.

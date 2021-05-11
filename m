From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mix2nix: init at 0.1.2
Date: Tue, 11 May 2021 07:14:31 +0000
Message-ID: <121555.c837969376@nixpkgs.nixlore.dev>
In-Reply-To: <121555@nixpkgs.nixlore.dev>
References: <121555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121555#issuecomment-837969376
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dlesl The error is actually due to something completely different.
one of the dependencies I was testing with `ssl_verify_fun` which should be built with `buildRebar3` was marked as being built by `buildMix`. buildMix builds dependencies into the _build directory. I think it's not a good idea to give buildRebar3 any knowledge of that directory. ideally erlang dependencies are marked with buildRebar3 and only buildMix knows about potentially where buildRebar3 builds dependencies.
Maybe I'm wrong on this, this is my initial reaction. I don't see buildRebar3 bringing dependencies from buildMix, but it might be possible. If we want it to work, then we need to tell buildRebar3 to look in the dependencies _build directory.

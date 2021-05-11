From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mix2nix: init at 0.1.2
Date: Tue, 11 May 2021 07:18:58 +0000
Message-ID: <121555.c837974779@nixpkgs.nixlore.dev>
In-Reply-To: <121555@nixpkgs.nixlore.dev>
References: <121555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121555#issuecomment-837974779
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thought that I had regarding buildMix and buildRebar3 was to clearly mark the dependencies as being a rebar3 one or a mix one.
A mix dependency will have something under _build while a rebar3 will have something under lib/erlang/lib.
Since we conflate everything under beamDeps, we have complexity around checking if the dependency is a mix or a rebar one and then adding the correct path to erl_libs.
To me this looks like the cleanest way, but it's also the way that involves the most work.
I'm curious to have your opinion on this.

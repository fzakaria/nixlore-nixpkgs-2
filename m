From: "ydlr" <ydlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Tue, 11 May 2021 18:27:17 +0000
Message-ID: <122374.c838957686@nixpkgs.nixlore.dev>
In-Reply-To: <122374@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#issuecomment-838957686
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada I have a couple of questions about your proposed changes to to build-mix.nix.

First, I don't understand why your installPhase is copying the _build instead of just the compiled assets. Your comment mentioned phoenix, but I was able to build phoenix just fine.

Second, your configurePhase is doing some things I don't quite follow. Why are Elixir dependencies treated different than other beam dependencies? Is it just to accommodate the changes your made in the installPhase? Also, you are looping over beamDeps, when you really need to be looping over the paths in ERL_LIBS. By looping over beamDeps, you fail to capture transitive dependencies.

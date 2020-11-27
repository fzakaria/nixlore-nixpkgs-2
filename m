From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC fixing build-mix
Date: Fri, 27 Nov 2020 11:02:44 +0000
Message-ID: <105002.c734778875@nixpkgs.nixlore.dev>
In-Reply-To: <105002@nixpkgs.nixlore.dev>
References: <105002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105002#issuecomment-734778875
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NobbZ Thanks for joining the RFC!
I've prepared a phx.new repo with some nix basics
https://github.com/happysalada/nix_demo
It includes a shell.nix (start the server with  `iex -S mix phx.server`)
I included 3 scripts to test the various tools (nix-elixir, mix-to-nix, build_mix)
All the relevant instructions to test are in the readme.
I tried using nixpkgs-unstable to test the water. All 3 tools fail the build.
As far as I know, the nix-elixir failure seems to be due to an old rebar3 package, so it should be a matter of just waiting for the next update of the channel (the rebar3 version update has been merged recently).

@DianaOlympos Thank you for your comment.
Have you checked the https://github.com/hauleth/nix-elixir. tool? It seems to me the closest to getting something that would work. 
To relate to the discussion you posted, nix-elixir is not trying to be a Fixed Output Derivation tool, that makes it simpler, that's why I think it's a simpler task to integrate it into nixpkgs I think.
That discussion made me discover this repo https://github.com/cw789/elixir_nix_seed
It looks quite complete, I'm going to add a deeper look.
(Thanks also for posting that discussion, I'll read it in more details. I'm definitely game to help in the maintenance of the ecosystem).

To summarize my point.
- I think there are many things that can be done, however integrating something like what nix-elixir is doing seems to be the easiest step forward. (it definitely leaves some problems to be addressed.)

Last, personally, I would really like a helper or an example to build a Phoenix project. I think it could remove a tremendous hurdle for the Elixir community to join the Nix ecosystem.

From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3Relx: link executables to bin dir and remove unnecessary dependency
Date: Thu, 03 Jun 2021 14:31:41 +0000
Message-ID: <124779.c853915865@nixpkgs.nixlore.dev>
In-Reply-To: <124779@nixpkgs.nixlore.dev>
References: <124779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124779#issuecomment-853915865
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some more testing and basically dependencies build with buildRebar3 or buildErlangMk will reference erlang in their output derivation.
I think if we want to remove the erlang reference we should look at trying to remove it from the beam deps first.
it seems buildMix references elixir too, so there might be some work to do there.

From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: remove "stray" reference from its BEAM artifacts
Date: Wed, 14 Sep 2022 18:37:25 +0000
Message-ID: <191200.c1247159061@nixpkgs.nixlore.dev>
In-Reply-To: <191200@nixpkgs.nixlore.dev>
References: <191200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191200#issuecomment-1247159061
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just happened to see this. I'll chime in real quick to say that I've usually seen these references only be in the debug info of Elixir BEAMs. In Sonic Pi, I removed these references by stripping them using `beam_lib:strip/1`: https://github.com/sonic-pi-net/sonic-pi/blob/fd8298a4f17a2cdeec45f036c466f54ec91874d5/app/linux-release.sh#L62-L64

I'm not sure if overwriting the references in the debug info via `remove-references-to` or just stripping debug info would be preferred, but I'm mostly neutral to either

From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC: build with hadrian
Date: Sat, 16 Jul 2022 16:39:12 +0000
Message-ID: <137127.c1186234969@nixpkgs.nixlore.dev>
In-Reply-To: <137127@nixpkgs.nixlore.dev>
References: <137127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137127#issuecomment-1186234969
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bgamari I had a look and started on it in #179184, building hadrian is already possible.

However, the problem is that ghcs-nix doesn't support any of the interesting things we do in nixpkgs for hadrian (cross compilation, specific settings, ...). I had a look and fear that we actually need to compile a custom hadrian for every GHC derivation since not everything we do can be mapped to the default flavours and transformers.

Thus my initial effort has stalled a bit, since it'll take some time to figure out how to translate underdocumented make build system settings into underdocumented hadrian build settings.

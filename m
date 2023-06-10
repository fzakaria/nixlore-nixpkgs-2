From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage layers are 2x too big
Date: Sat, 10 Jun 2023 19:41:46 +0000
Message-ID: <94636.c1585787125@nixpkgs.nixlore.dev>
In-Reply-To: <94636@nixpkgs.nixlore.dev>
References: <94636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94636#issuecomment-1585787125
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will each package go to a separate layer?

there’s only 120 something layers available so not exactly 

streamLayeredImage will put “most popular”  packages into their own layer and once layer limit is reached lump everting that’s left into one final layer. This approach is suboptimal for most cases when the layer limit is reached. To optimise things for your use case you’d need something like [this](https://github.com/NixOs/nixpkgs/pull/122608) or alternatively [this](https://github.com/nlewo/nix2container) (haven’t used the latter)

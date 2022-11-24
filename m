From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix callHackageDirect hash on nix 2.3
Date: Thu, 24 Nov 2022 03:57:36 +0000
Message-ID: <202583.c1325924801@nixpkgs.nixlore.dev>
In-Reply-To: <202583@nixpkgs.nixlore.dev>
References: <202583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202583#issuecomment-1325924801
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't quite understand what the relevance of Nix 2.3 is to this PR.

Yeah sorry should've clarified that, on Nix 2.4 and up all you need to do is add a `sha256 = ""` and nix will assume an empty hash for you, which is significantly less painful. Though for those stuck on 2.3 don't directly have that, which is why I was mentioning 2.3 at all. Obviously if we never give a sha256 at the moment we get an eval error back regardless of nix version, sorry for the confusion!

> Do other fetchers in nixpkgs have a similar shim for Nix 2.3?

Not that I'm aware of at the moment, so the 100% sparks the question if we should even attempt to go against the norm in nixpkgs.

Either way I think we should 100% return a warning regardless about not giving a sha256!

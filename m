From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnomeExtensions: add patch framework and fix extensions
Date: Mon, 13 Sep 2021 21:11:09 +0000
Message-ID: <137131.c918580144@nixpkgs.nixlore.dev>
In-Reply-To: <137131@nixpkgs.nixlore.dev>
References: <137131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137131#issuecomment-918580144
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a good change.

Setting the install phase and using dontBuild gives us the most flexibility and minimizes surprises for people stumbling over this.

I am not totally convinced by the filename `extensionPatches.nix` because we will probably do arbitrary overrides in there. Not only patches. (Also in general the patches won‘t literally be in that file.) So I would call it `overrides.nix` or something similar. I am not against merging in this state, but you can take it into consideration.

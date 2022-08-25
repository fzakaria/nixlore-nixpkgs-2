From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Thu, 25 Aug 2022 14:21:13 +0000
Message-ID: <188272.c1227329360@nixpkgs.nixlore.dev>
In-Reply-To: <188272@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#issuecomment-1227329360
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> oh the whole thing gets stuffed into the toml. src, version and everything. TBH I really don't like this:

You _could_ rewrite it in a more verbose way if you wanted to. Look at how https://github.com/nix-community/gomod2nix/blob/master/generic.nix or https://github.com/crypto-org-chain/chain-main/blob/master/default.nix are constructed for example.

There are very good reasons to do it this way though. In `buildGoModule` `src` and `vendorSha256` requires you to update multiple hashes which is absolutely terrible UX.
I didn't want to repeat this terrible UX and made the code generated file the _only_ thing you need to update as a single atomic unit. 

Otherwise we'd have a similarly bad user experience once again for very little reason.

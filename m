From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allowing NixOS VM's to be run on macOS
Date: Sun, 18 Sep 2022 11:48:47 +0000
Message-ID: <108984.c1250252986@nixpkgs.nixlore.dev>
In-Reply-To: <108984@nixpkgs.nixlore.dev>
References: <108984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1250252986
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * cache.nixos.org should probably host those cached build products instead of using my own cache so that there's a better chain of trust

We should add the default config `toplevel` to the `nixpkgs-darwin` jobsets, so that we can guarantee its availability in the cache.

Perhaps the keys could be loaded through a 9p mount instead of baking them into the config?

Maybe enable automatic gc? That will save some annoyance and confusion. Relevant paths will be gc-rooted on the host anyway, and copying between the host and vm should be fairly quick.

Having this in a nix-darwin module would be awesome.

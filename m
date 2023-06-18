From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codesign_allocate: use absolute path
Date: Sun, 18 Jun 2023 08:36:51 +0000
Message-ID: <238323.c1596035342@nixpkgs.nixlore.dev>
In-Reply-To: <238323@nixpkgs.nixlore.dev>
References: <238323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238323#issuecomment-1596035342
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I force-pushed over the previous changes as I found a better solution. We can just push down `postLinkSignHook` from `stage0` to later stages and that solves the bootstrap build errors. I looked at the derivation dependency tree and everything looks ok to me. It will take a few hours to rebuild and confirm that this is working as expected but I'm fairly confident this will work.

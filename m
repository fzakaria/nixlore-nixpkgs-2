From: "flozy" <flozy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krusader: add qtbase
Date: Tue, 21 Dec 2021 17:52:58 +0000
Message-ID: <105095.c998979211@nixpkgs.nixlore.dev>
In-Reply-To: <105095@nixpkgs.nixlore.dev>
References: <105095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105095#issuecomment-998979211
X-GitHub-Login: flozy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because I had the problem again when updating to version 21.11.
Funnily enough, I've already forgotten the problem and googled again and found this post :-)

So if someone else runs into the same problem here is the solution.

In the meantime I have found out that it is probably related to my graphics card:
VGA compatible controller: NVIDIA Corporation GK208B [GeForce GT 710] 

The problem only occurs on my work computer with an nvidia graphics card. On which the "nouveau" driver is running after the update because the card is too old for the "nvidia" driver. All other three systems with NixOS run without problems and ATI graphics cards.

Here is my workaround:
  $ mkdir -p ~/tmpdev && cd ~/tmpdev
  $ git clone --depth=1 https://github.com/nixos/nixpkgs
  $ export NIXPKGS=~/tmpdev/nixpkgs
  $ ls $NIXPKGS

Edit: ~/tmpdev/nixpkgs/pkgs/applications/misc/krusader/default.nix
Add: "qtbase,"  at the end of the 1 line (see above)

  $ nix-env -f $NIXPKGS -iA krusader

And lo and behold, krusader starts as desired.

For the workaround see also:
https://nixos.wiki/wiki/Nixpkgs/Create_and_debug_packages

P.S. Unfortunately, the change was not adopted. Maybe it's also because that was my first commit in my life. If someone can tell me what I have to do differently for the change to take effect. I am open to suggestions.

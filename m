From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs package map-2.1 fails to build, with a 404 error
Date: Sat, 13 Mar 2021 15:45:34 +0000
Message-ID: <116106.c798533824@nixpkgs.nixlore.dev>
In-Reply-To: <116106@nixpkgs.nixlore.dev>
References: <116106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116106#issuecomment-798533824
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I've been able to find out about this. Apparently `map-2.1.el` no longer exists on Elpa. But an lzipped version does: http://elpa.gnu.org/packages/map-2.1.el.lz. And [a .tar exists of the newer version](http://elpa.gnu.org/packages/map-3.0.tar), 3.0. So it would seem to be a matter of updating the derivation to unarchive these files. But if [the nix file which builds this](https://github.com/applePrincess/nixpkgs/blame/fa8f0094573c5e56fdfa3cadc54cf30b02d0d49c/pkgs/applications/editors/emacs-modes/elpa-generated.nix) is generated somehow, then maybe the logic behind how this is generated needs to be amended. 

Paging @ttuegel, @mdorman, @rasendubi, and @adisbladis, who are in the blame for that file.

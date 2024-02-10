From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Revive FreeBSD stdenv
Date: Sat, 10 Feb 2024 20:53:34 +0000
Message-ID: <254801.c1937118809@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801#issuecomment-1937118809
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update! Pretty much all of the questions from the previous iteration of this PR have been resolved.

- The nix changes have been submitted upstream. https://github.com/NixOS/nix/pull/9968
- I was able to remove the freebsd version number from the platform tuple. This means that we will have to default to the lowest supported version of the freebsd userland, which I am declaring right now to be 14. I may fix 13 at some point and add it 
- Artemis was able to write a script for automatically pulling in hashes for the freebsd source tree on a variety of branches. This reduces the maintenance burden a lot, we just need to pick a support policy. I'm thinking "two major versions", meaning that we'll support 15 when it comes out and drop 14 when 16 comes out. We can also support only the most recent minor release of the major branch, in addition to the releng branches, where security fixes are applied.
- I am willing to stay on as a primary support person for this platform. I will also probably be applying to maintain the freebsd ports tree version of nix.

New bits...

- I went pretty hard on fixing compatibility issues with a variety of nixpkgs entries for freebsd. My goal was to get hydra building, which I succeeded at (may have regressed since a month ago), though tests failed. I also tried to get Gnome and Xfce working, which I failed at, but made some headway. Xterm works, I think I was making my way toward gnome-console last I was trying.
- CI for all of this is up in the air but can start to come together as soon as we get a) nix merged and released into nixpkgs, and b) hosting. Obviously the second is going to be harder, though if anyone has any pointers on applying for e.g. grants I can give that a shot. If it comes to it I can donate cores from my personal machine.

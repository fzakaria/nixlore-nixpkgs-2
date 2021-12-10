From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: migrating to flakes: `nixos-rebuild switch` can produce a broken system
Date: Fri, 10 Dec 2021 20:54:14 +0000
Message-ID: <142759.c991286672@nixpkgs.nixlore.dev>
In-Reply-To: <142759@nixpkgs.nixlore.dev>
References: <142759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142759#issuecomment-991286672
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as i know, these are the cases that can trigger this issue:

1, a user using flakes on nixos-unstable, without explicitly specifying a 2.4 nix package, switches to the 21.11 branch.

2, a user on nixos-21.11 explicitly upgrades to nix 2.4, starts using flakes, then downgrades to nix 2.3.

3, there was a brief period before the 21.11 release where the 21.11 branch used nix 2.4, but was then downgraded to 2.3. So If a user was using 21.11 before release, used flakes, and didnt explicitly specify a nix 2.4 package, a mere channel update would break their system.

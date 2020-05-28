From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadd-notification-center: init at 1.7.2
Date: Thu, 28 May 2020 21:15:15 +0000
Message-ID: <89118.c635611890@nixpkgs.nixlore.dev>
In-Reply-To: <89118@nixpkgs.nixlore.dev>
References: <89118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89118#issuecomment-635611890
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>or it might be useless, as it might be better to package it as deadd-notification-center as that's what it's referred to in the README a lot and on the AUR

Makes sense to me, I renamed everything. 

> Here's something I was trying based on carp:

Wow that looks great! Without the broken system-locale, it would probably work. Not sure how to test that theory though.

From source would be nice, but I'll keep it as a binary package for now, because of the time issue. I think it makes sense, since that is how the author released the program. Maybe if they release it to hackage it can packaged with that or as a haskell derivation if the time issue is fixed.


>This is a nifty line you can keep for if you get it building from source: repo = builtins.replaceStrings ["-"] ["_"] pname;
(or you can put it in the fetchurl string)

Thats cool, I might be able to use that somewhere else
>Also I only found one other package using haskellPackages.mkDerivation like this, taskell and even taskell is in configuration-hackage2nix.yaml (note: might need to remove the nix derivation in favor of the hackage2nix stuff?)

The hackage taskell is marked as broken, so I guess that is why the separate derivation was created.

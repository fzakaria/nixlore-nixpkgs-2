From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Universal module for matrix appservices/bridges
Date: Sun, 18 Apr 2021 20:40:24 +0000
Message-ID: <114419.c822057595@nixpkgs.nixlore.dev>
In-Reply-To: <114419@nixpkgs.nixlore.dev>
References: <114419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114419#issuecomment-822057595
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can take a look at the way I set it up on my server: https://gitlab.com/coffeetables/myrdd/-/blob/master/profiles/matrix/appservices.nix.

I think optimally if the appservice is really simple, a module wouldn't even be necessary. As you should only need 3-4 lines of nix code to setup a appservice. 
But there are some things a module for an individual appservice could provide:
 - you can use freeform types to document some specific settings for that appservice
 - also set better default settings, but the default method is just to pull upstream defaults, so thats usually not necessary
 - add database support ex. services.matrix-appservices.puppet-discord.postgres
 
As you already did, the best first step is to add the packages, that already gives pretty good support with this module.

Unrelated, but I realized that this PR uses IFD, so I have to switch the defaults merging to happen on startup with `yq`

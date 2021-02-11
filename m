From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/disnix nixos/dysnomia: drop modules
Date: Thu, 11 Feb 2021 09:22:30 +0000
Message-ID: <110799.c777305137@nixpkgs.nixlore.dev>
In-Reply-To: <110799@nixpkgs.nixlore.dev>
References: <110799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110799#issuecomment-777305137
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should not have been necessary -- there was already a new Disnix released (version 0.10) not long before the Nixpkgs 20.09 release.

Furthermore, the issue with rootPassword in the Dysnomia module was fixed as well -- it is now no longer exposed. As a matter of fact, it no longer uses username/password authentication anywhere anymore.

The only reason that I respond to this issue now is because it was buried very deeply in my mailbox, in which I have thousands of notifications emails. This one probably slipped through, but the issue was addressed nonetheless.

While I could easily revert this merge request and restore the functionality, I have not done this yet for a different reason -- I have my doubts whether these modules should come back into Nixpkgs/NixOS. Ideally, I want to manage them outside Nixpkgs/NixOS, but unfortunately, there is no easy way to do that yet, until Nix flakes become more mature and an accepted solution.

Maybe I still restore the packages -- you only need the Disnix service to make it run in multi-user mode and/or to expose the properties of services deployed in a NixOS configuration as Dysnomia containers (deployment targets for Disnix). Disnix/Dysnomia can still be used in single-user mode and for systems that don't rely on parts that are provided by NixOS.

Unfortunately, I know people who still rely on the availability of these modules, so for the time being, I may have no other choice, but to restore them.

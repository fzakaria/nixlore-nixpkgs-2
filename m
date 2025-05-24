From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add upgradeFrom option to upgrade from an old postgresql version
Date: Sat, 24 May 2025 13:00:29 +0000
Message-ID: <129285.c2906820695@nixpkgs.nixlore.dev>
In-Reply-To: <129285@nixpkgs.nixlore.dev>
References: <129285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129285#issuecomment-2906820695
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @wolfgangwalther @ma27 @thoughtpolice (current NixOS postgresql team) — what is the postgresql team’s opinion on this suggestion?

I was quite surprised after switching to NixOS to learn that the upgrading procedure for PostgreSQL is so manual (documentation: https://nixos.org/manual/nixos/stable/#module-services-postgres-upgrading). Sure, some people have complicated custom setups and need to put more work into upgrades, but most people won’t, and for those, upgrading should be easy. 

If I use PostgreSQL 15 and want to upgrade to version 16, why should I have to do anything else but change the version in my NixOS configuration? The pre-start script should figure out that there is no data for v16, but there is data for v15, and upgrade my cluster’s v15 data (without modifying or deleting it) into the v16 data dir, then start v16.

(Having to specify the old version explicitly, as this PR suggests, is a minor annoyance compared to how manual the upgrade process is today.)

NixOS’s declarative approach is what interests me in the project. Declaring “PostgreSQL should now be v16” feels like the right level of abstraction to me (having to craft custom shell scripts as the NixOS manual suggests does not!). Thanks for considering this feature for the PostgreSQL module!

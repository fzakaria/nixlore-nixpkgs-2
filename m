From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NSD DNSSec broken after BIND 9.18.0
Date: Sun, 16 Oct 2022 12:32:03 +0000
Message-ID: <169442.c1279960541@nixpkgs.nixlore.dev>
In-Reply-To: <169442@nixpkgs.nixlore.dev>
References: <169442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169442#issuecomment-1279960541
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. Sorry, I completely forgot about this. I am currently looking into it. LDNS is just a C library for DNS programming. It offers example programs that include everything to setup DNSSEC. It does however lack the automatic key management and rollover functionalities of binds keymgr.

NSD is suggesting(?) to use [OpenDNSSEC](https://nlnetlabs.nl/projects/opendnssec/) for policy based key management, like dnssec-keymgr is doing it. The project however, seems kinda dead. The Wiki with all the documentation does not work. The source repo however has seen some kind of activity. 

I still can’t use DNSSEC so my knowledge about it is minimal. Does one of you know any best practices regarding DNSSEC and NSD? Should we use OpenDNSSEC or the simple LDNS tools and dismiss key-rollover/mimic it somehow. Is there another better tool that is broadly used?

Do you have examples for using/setting it up?

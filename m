From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: 3.14.1 -> 3.15.1
Date: Wed, 09 Dec 2026 12:37:48 +0000
Message-ID: <572832.c7551228099@nixpkgs.nixlore.dev>
In-Reply-To: <572832@nixpkgs.nixlore.dev>
References: <572832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572832#issuecomment-7551228099
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209123748.nW_XFy9n1X8SMj3-rx0OOf-9y8SDQ0FijgTMTqNhsBU@z>

just want to mention here, so that y'all are made aware in advance: we just merged the change to make nixpkgs default to llvm 23 to `staging`, which does break building `geos` on darwin: https://hydra.nixos.org/build/355889706/log. i haven't checked yet, but this update does fix that according to the changelog. if this pr is merged before that staging-next cycle starts (in about 1.5 weeks, probably), great! otherwise, we can likely just disable that test until you all are ready to land this pr, as upstream just disabled some of those specific checks as well: https://github.com/libgeos/geos/commit/75c538dc1841a905f0cc771230ce67e405343fb9.

edit: okay, i just tested, and fwict this actually doesn't fix it. confusing. annoying. will investigate more later, i guess.

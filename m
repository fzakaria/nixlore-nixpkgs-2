From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIS: random bumps
Date: Tue, 25 May 2021 19:59:18 +0000
Message-ID: <124299.c848219872@nixpkgs.nixlore.dev>
In-Reply-To: <124299@nixpkgs.nixlore.dev>
References: <124299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124299#issuecomment-848219872
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Are there other options?
> 
> Would it (for now) be easier to keep `proj` as proj 7 and have `proj_8` for packages requiring the newer proj 8? (I guess the latter group is currently limited to only the bumped `qmapshack`, or are there others?)

Why would we do that? We shouldn't enslave ourselves to poorly maintained upstream projects.
If I understand it correctly, the API change was done in PROJ 6, the old API was deprecated in PROJ 7 and removed in PROJ 8.
I see no reason not to mark these packages as broken and leave it up to their users to replace `proj` with `proj_7` in an overlay.

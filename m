From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIS: random bumps
Date: Tue, 25 May 2021 19:06:24 +0000
Message-ID: <124299.c848187349@nixpkgs.nixlore.dev>
In-Reply-To: <124299@nixpkgs.nixlore.dev>
References: <124299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124299#issuecomment-848187349
X-GitHub-Login: tollb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tollb Do you think it's an option to switch to an unreleased version of mapnik or ask upstream to make a new release?

@dotlambda Good questions. I don't have complete answers, but here is some background:
1. The last mapnik release (3.1.0) was in January, and there has only been one release a year the last few years.
2. It appears that there will be additional work required in python-mapnik to support the new proj api, which is planned by upstream. See: https://github.com/mapnik/mapnik/pull/4202#issuecomment-808166105. There is a proj6 branch for python-mapnik, but the work hasn't been merged to master: https://github.com/mapnik/python-mapnik/commits/proj6
3. It looks like Debian sid is still building mapnik 3.1.0 with proj 7.2.1.
4. It appears that arch linux is trying to build mapnik 3.1.0 with proj 8, but I'm not sure that it successfully includes proj support.

Although there are upstream patches, it may not be a good idea to get ahead of upstream (or other major distributions) since we probably lack the ability to test these packages effectively; the new proj support has required a large set of changes for mapnik.

Are there other options?

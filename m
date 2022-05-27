From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uvicorn: 0.17.5 -> 0.17.6
Date: Fri, 27 May 2022 17:40:59 +0000
Message-ID: <174783.c1139877202@nixpkgs.nixlore.dev>
In-Reply-To: <174783@nixpkgs.nixlore.dev>
References: <174783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174783#issuecomment-1139877202
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Graham and I briefly discussed one possible way to address this: a `home-assistant-component-tests` derivation, with each individual test available in the `passthru` of that derivation. This way ofborg will think of `home-assistant-component-tests` as a single derivation, but the individual component tests may still be built by utilizing the `passthru` functionality.
> 
> That would make nixpkgs-review not build those packages anymore.

How so? My suggestion was to make `home-assistant-component-tests` essentially be a single, combined derivation of all the current tests, so they would all be built when building that attribute. Individual tests would be available through the same attribute paths as now, but using the `passthru` mechanism so it isn't counted towards an actual rebuild.

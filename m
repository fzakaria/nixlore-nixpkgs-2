From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 21 Dec 2020 00:31:30 +0000
Message-ID: <100655.c748696342@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-748696342
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@smcv is there way for you all to publish what libraries and library versions you expect to be present in the bwrapped namespace? And then allow for a way to disable containerization and inherit from the environment? E.g. `PRESSURE_VESSEL_SKIP_BWRAP=1`

The goals of NixOS's bwrap'ing and the pressure_vessel bwrap'ing seem to align a lot on the final desired state, but differ on assumptions about the start state; and this seems to be causing the most pain.

Implementing and maintaining the steam runtime dependencies should be a lot easier for NixOS, as we are not opinionated about what should be present in the wrapped environment, and can essentially "manifest" dependencies or an environment from nothing. Current FHS logic can be found: https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/steam/fhsenv.nix

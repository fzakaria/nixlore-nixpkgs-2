From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r-modules: fix R packages
Date: Mon, 23 Aug 2021 23:15:12 +0000
Message-ID: <128735.c904197509@nixpkgs.nixlore.dev>
In-Reply-To: <128735@nixpkgs.nixlore.dev>
References: <128735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128735#issuecomment-904197509
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `fftwtools`, I made the change because of the hydra build log which showed fftwtools breaking without pkg-config: https://hydra.nixos.org/build/146252915/log/tail

lwgeom seems to be a mixup at my end. I'll remove it from this PR and see if it builds for me. 

Other packages I have attempted to fix are
- `r_import` - there was a naming collision with Nix, 
- `R_cache` - there is another PR to fix R_cache,  #129746. Here I just patch R_cache, #129746 is more general and creates a new override category so any future packages that expect a home directory can be easily fixed.

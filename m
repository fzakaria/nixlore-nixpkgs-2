From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r-modules: fix R packages
Date: Mon, 23 Aug 2021 13:13:22 +0000
Message-ID: <128735.c903755538@nixpkgs.nixlore.dev>
In-Reply-To: <128735@nixpkgs.nixlore.dev>
References: <128735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128735#issuecomment-903755538
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm that this fixes `exactextractr`, `lpsymphony` and `terra`. However, `nix-shell -p 'rWrapper.override{ packages = [ rPackages.fftwtools rPackages.lwgeom ]; }' --pure` seems to build fine even without these changes. How do I test that the changes to `fftwtools` and `lwgeom` are needed? Also, are there any other packages that changed? It's hard to tell with the interspersed `with pkgs` refactoring.

I don't know much about R, but the changes look OK. If you tell me that the changes to the other packages, (such as `fftwtools` and `lwgeom`) are needed, then that should be enough.

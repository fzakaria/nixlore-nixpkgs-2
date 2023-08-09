From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.reticulate: fallback to python3 from nixpkgs
Date: Wed, 09 Aug 2023 05:42:41 +0000
Message-ID: <244612.c1670708834@nixpkgs.nixlore.dev>
In-Reply-To: <244612@nixpkgs.nixlore.dev>
References: <244612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244612#issuecomment-1670708834
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My two cents: in my opinion, I would say that a version of Python and packages provided through Nix should always take precedence over any other Pythons installed, as the default behaviour, regardless of where the Shell gets started. That is personally what I expect, and is likely the least surprising. 

If I nix-build a shell and listed Python and Python packages, if I then run `reticulate::py_config()`, I would expect, 100% of the time, to see that version of Python and packages. 

If a user, however, simply installs reticulate and no Python or Python packages, then previously-installed Pythons should get used, with the priority that reticulate usually uses.

From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.reticulate: fallback to python3 from nixpkgs
Date: Fri, 21 Jul 2023 04:55:28 +0000
Message-ID: <244612.c1644980341@nixpkgs.nixlore.dev>
In-Reply-To: <244612@nixpkgs.nixlore.dev>
References: <244612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244612#issuecomment-1644980341
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this approach is overall right, but I wonder if defaulting to `pkgs.python3` is useful or if it will ultimately lead to confusion via various `no package named ...` whereas `no python found` might be better.  Perhaps a null default might be better?

Also, your approach seems like it still allows dynamically overriding via RETICULATE_PYTHON, in which case this isn't incompatible at all with #244576.

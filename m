From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.reticulate: fallback to python3 from nixpkgs
Date: Sat, 22 Jul 2023 05:45:15 +0000
Message-ID: <244612.c1646497119@nixpkgs.nixlore.dev>
In-Reply-To: <244612@nixpkgs.nixlore.dev>
References: <244612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244612#issuecomment-1646497119
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure what's the least surprising. At the moment, a `nix-shell -p R rPackages.reticulate python3Packages.numpy` works fine, with reticulate being able to find a python through the numpy in the environment, yet `nix-shell -p R rPackages.reticulate` fails to function at all as it can't find a python. If we fallback to a python as in this patch, then the latter also works with a plain python.

You're right, this is not incompatible with your patch.

From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix ar command path in GHC
Date: Tue, 26 Jan 2021 03:45:00 +0000
Message-ID: <110695.c767276686@nixpkgs.nixlore.dev>
In-Reply-To: <110695@nixpkgs.nixlore.dev>
References: <110695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110695#issuecomment-767276686
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce this using the steps explained by @TerrorJack in https://github.com/NixOS/nixpkgs/pull/110695#issuecomment-766693562.  One thing that I had to be careful with is that I have `ar` available in `/run/current-system/sw/bin/ar`, so I had to make sure to run `nix run --ignore-environment -f ../. cabal-install ghc -c cabal build` (specifying the `--ignore-environment` flag).

On https://github.com/NixOS/nixpkgs/pull/85136#issuecomment-620530729, @peti specifically talks about the case where you can get `cabal-install` from nixpkgs, but get binutils and ghc from your distro.  However, I don't really understand whether the fix in this PR is fixing a bug of GHC (in that the path to `ar` is not properly recorded) or a "feature" of GHC (in that you can use a different version of binutils between compiling GHC and actually using it).  If it is fixing a bug, then I imagine it should probably be fixed upstream?  Is there a bug report upstream somewhere?  If not, could you create one @TerrorJack?

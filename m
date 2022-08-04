From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically mark packages broken
Date: Thu, 04 Aug 2022 05:28:53 +0000
Message-ID: <185049.c1204777976@nixpkgs.nixlore.dev>
In-Reply-To: <185049@nixpkgs.nixlore.dev>
References: <185049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185049#issuecomment-1204777976
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not that I think it will be that helpful for the general case, but we have an elaborate system to automatically mark Haskell packages as broken based on the build results from Hydra.

- This is the script that pulls the build status for each package from Hydra: https://github.com/NixOS/nixpkgs/blob/35e26e2fea230ec7325e1811faa86b6072133927/maintainers/scripts/haskell/hydra-report.hs
- This is the script that uses the build status to automatically (semi-automatically?) mark failing packages as broken: 
https://github.com/NixOS/nixpkgs/blob/35e26e2fea230ec7325e1811faa86b6072133927/maintainers/scripts/haskell/mark-broken.sh

We have a document describing how we maintain the Haskell stuff in Nixpkgs (although only part of it is about marking things as broken): https://github.com/NixOS/nixpkgs/blob/35e26e2fea230ec7325e1811faa86b6072133927/pkgs/development/haskell-modules/HACKING.md

Here's an example build status report where you can see some Haskell packages (that have maintainers) have failed to build, so they need to either be fixed or marked broken: https://github.com/NixOS/nixpkgs/pull/180512#issuecomment-1178522352

After using this system for about a year or so, the biggest pain point is that Hydra is quite flaky, especially for darwin and aarch64-linux builds.  It is very common for us to see build failures on darwin and aarch64-linux that are fixed just by restarting the build on Hydra.  It is very frustrating (especially as someone who doesn't use other of those systems).

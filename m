From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa-git
Date: Thu, 24 Mar 2022 21:51:20 +0000
Message-ID: <165636.c1078418162@nixpkgs.nixlore.dev>
In-Reply-To: <165636@nixpkgs.nixlore.dev>
References: <165636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165636#issuecomment-1078418162
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Such a package would not work very well with the concept of nix(pkgs): nix always verifies the hash of sources it downloads for a build, meaning that in order to track a git branch the package would have to get updated every couple of hours, passing reviews and rebuilding dependent packages.

If you don't mind rebuilding half of your system locally (including but not limited to your web browser and your desktop environment as they depend on mesa directly), you can override the src attribute of the mesa package in an [overlay](https://nixos.org/manual/nixpkgs/stable/#chap-overlays) or by getting a local checkout of nixpkgs, changing the mesa package there and telling nix to rebuild your system using the local checkout instead of the usual channel: `sudo nixos-rebuild -I nixpkgs=/path/to/checkout boot`.

And of course tracking main is not enough, the really spicy stuff is always in the merge requests... :wink:
For those you can use `fetchpatch` to get the combined merge request patchset ("download as e-mail patches" in gitlab) straight into the `patches` list of the package.

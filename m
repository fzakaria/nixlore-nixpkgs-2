From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Woodpecker CI does not work correctly out of the box
Date: Wed, 16 Aug 2023 19:29:05 +0000
Message-ID: <249602.c1681160730@nixpkgs.nixlore.dev>
In-Reply-To: <249602@nixpkgs.nixlore.dev>
References: <249602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249602#issuecomment-1681160730
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi James!

I'd suggest you go look at [my configuration](https://git.belanyi.fr/ambroisie/nix-config/src/commit/424bb2e7b9dcaa3591a60d3895a76f91e2122f5e/modules/services/woodpecker) to see how to configure Woodpecker, as it should be a pretty good example of setting up multiple agents with different backends.

1. Indeed, this should be using `local` instead of `exec`, this was a typo in the docs.
2. `plugin-git` is [packaged in nixpkgs](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/tools/continuous-integration/woodpecker-plugin-git/default.nix) already.
3. I have not had any issues relating to a configuration file, I would advise you to ask this on their [matrix channel](https://matrix.to/#/#woodpecker:matrix.org) to discuss it further.

The issue regarding private repositories is _not_ due to NixOS, and should be fixed by [this PR](https://github.com/woodpecker-ci/woodpecker/pull/2017).

I'm not sure what issue you have against the current modules as they exist today, but please do provide feedback on what we could improve in our documentation.

From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trace: warning: mdadm: Neither MAILADDR nor PROGRAM has been set. This will cause the `mdmon` service to crash.
Date: Wed, 13 Sep 2023 19:14:27 +0000
Message-ID: <254807.c1718178160@nixpkgs.nixlore.dev>
In-Reply-To: <254807@nixpkgs.nixlore.dev>
References: <254807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254807#issuecomment-1718178160
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed this error on a rebuild.

Not sure if related, but I run on ZFS root.

I see in the docs for this option https://search.nixos.org/options?channel=unstable&show=boot.swraid.enable&from=0&size=50&sort=relevance&type=packages&query=swraid that the logic for defaulting it to `true` is simply a check for whether your `stateVersion` is older than `23.11`. Mine is `22.05`, which I guess is why it's true, but I don't think it should be. Not sure why the logic for defaulting this to true has anything to do with the `stateVersion` (or more particularly I guess, why it ONLY has to do with the `stateVersion`, and not, say, whether or not I actually have a software RAID defined, or evidence of one...)

Part of the problem is that my (very slightly older) unstable version of NixOS didn't even understand that option and errored, so I basically have to update it and experience potential "unsoundness" just to get to the part where I can configure it to `false`

Not sure if the Nix language has something like an "only set this option if it's an understood/defined option" function

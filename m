From: "MaxDaten" <MaxDaten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dockerTools.mergeImages` fails during `cp -R --no-clobber inputs/*/* image/`
Date: Sat, 12 Aug 2023 19:51:03 +0000
Message-ID: <248616.c1676075431@nixpkgs.nixlore.dev>
In-Reply-To: <248616@nixpkgs.nixlore.dev>
References: <248616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248616#issuecomment-1676075431
X-GitHub-Login: MaxDaten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for investigating!

> I don't know how to best go about obtaining the `--update=none` behavior everywhere, should the flag be dependent on the version of `stdenv.coreutils` somehow? Maybe we can just assume that `cp` in `runCommand` will be a new version from now so that we can use `--update=none` everywhere?

I'm not familiar with the backward compatibility policy of the nix ecosystem, but I would assume that the most recent version of `mergeImage` can assume most recent coreutils. Might happen that someone is overlaying old coreutils but then you might just need to overlay the old `mergeImages` too, if you can pinpoint it down to coreutils cp.

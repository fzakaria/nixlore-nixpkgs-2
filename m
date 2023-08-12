From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dockerTools.mergeImages` fails during `cp -R --no-clobber inputs/*/* image/`
Date: Sat, 12 Aug 2023 15:25:17 +0000
Message-ID: <248616.c1675962997@nixpkgs.nixlore.dev>
In-Reply-To: <248616@nixpkgs.nixlore.dev>
References: <248616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248616#issuecomment-1675962997
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for linking the manual. It looks like `cp` will exit with a non-zero status code in case of files that are already present now.

The coreutils changelog states that `--update=none` now reproduces the behavior `--no-clobber` had at the time I wrote the mergeImages script.

https://github.com/coreutils/coreutils/blob/f31229ebd1b339b85d54c24e3b79a8262b3202d2/NEWS#L148-L150

I was able to build `dockerTools.examples.mergedBashAndRedis` by changing `--no-clobber` to `--update=none`.

I don't know how to best go about obtaining the `--update=none` behavior everywhere, should the flag be dependent on the version of `stdenv.coreutils` somehow? Maybe we can just assume that `cp` in `runCommand` will be a new version from now so that we can use `--update=none` everywhere?

Given that all files that are present in both docker images apart from the manifest.json and repositories files should be content addressed the only issue with removing `--no-clobber` is that time is spent unnecessarily writing content that's already present, so removing the `--no-clobber` flag altogether might make sense.

From: "wishfort36" <wishfort36@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] init labplot, cantor and supporting libraries
Date: Thu, 21 Jul 2022 13:26:24 +0000
Message-ID: <179752.c1191483962@nixpkgs.nixlore.dev>
In-Reply-To: <179752@nixpkgs.nixlore.dev>
References: <179752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179752#issuecomment-1191483962
X-GitHub-Login: wishfort36
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great work! Cantor not being in nixpkgs has irked me for a while. I once tried to make a build based on the previous PR, but it didn't work with sage, so I gave up.

Just a word of warning to those testing this: With the current build of sage in nixpkgs, Cantor (in this PR) doesn't work with sage. It will give errors like this:

```
>>> 1+1
The Sage process exited while evaluating this expression
The last output was:
```

The `cantor-execsage` script (in `share/cantor/sagebackend` in the build) runs `sage-ipython`, which isn't in `$PATH` in the nixpkgs build of sage. This seems to be the `sage` package(?) providing only a single executable to `$PATH`, called `sage`, which is a shell script that sets some env variables and calls `sage` from the `sage-with-env` package. Said package has a `sage-ipython` binary.

Cantor seems to work with sage when the `bin` folder in `sage-with-env` is added to the `$PATH`. The following made it work for me:

```
$ cd /nix/store/0dsvd919q9yx3i2rp649lf9fx17bvmwr-sage-with-env-9.6/bin/
$ PATH="$(pwd):$PATH"
$ # (run cantor)
```

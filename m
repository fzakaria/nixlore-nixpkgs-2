From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcoro: 0.4.0 -> 0.6.0
Date: Wed, 21 Sep 2022 01:16:22 +0000
Message-ID: <185191.c1253080004@nixpkgs.nixlore.dev>
In-Reply-To: <185191@nixpkgs.nixlore.dev>
References: <185191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185191#issuecomment-1253080004
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@puffnfresh it looks like the packages depending on qcoro also need to use GCC11. Else they, too, fail with:

```
g++: error: unrecognized command line option '-fcoroutines'
```

I also think using `gcc11Stdenv` is the proper way to go. Yes we're losing some niceties from the Qt5 mkderivation, but uh, that's how the cookie crumbles.

I want you to check the changes here, if you think they're alright (or if a few days pass) we can push this to this PR and merge. Tested to build and run on x86_64 and aarch64.

 - https://github.com/NixOS/nixpkgs/compare/master...samueldr:nixpkgs:wip/qcoro-aarch64-fixups

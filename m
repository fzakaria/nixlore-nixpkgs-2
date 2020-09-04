From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libjack2 doesn't cross-compile
Date: Fri, 04 Sep 2020 17:06:43 +0000
Message-ID: <96548.c687273503@nixpkgs.nixlore.dev>
In-Reply-To: <96548@nixpkgs.nixlore.dev>
References: <96548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96548#issuecomment-687273503
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is generic nixpkgs tooling to support cross-compilation for multiple packages using `waf` as a build system - see https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/wafHook/setup-hook.sh.

Skimming through it, it seems there's a (currently unused by any other package) `dontAddWafCrossFlags` flag - see 032d5e7e837eaa295f2afec87a39a4ced2c1bc97.

The original commit message says `--cross-compile` and `--cross-execute` seem to be a common convention to make it a reasonable default - not sure why `libjack2` behaves differently here.

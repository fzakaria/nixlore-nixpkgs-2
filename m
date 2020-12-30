From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] raspberrypi: update firmware, linux, tools to latest (~2020-12-01)
Date: Wed, 30 Dec 2020 23:24:05 +0000
Message-ID: <107637.c752788529@nixpkgs.nixlore.dev>
In-Reply-To: <107637@nixpkgs.nixlore.dev>
References: <107637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107637#issuecomment-752788529
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@petabyteboy yes, the raspberrypi device tree files unfortunately seem to use some custom format/extension [which doesn't seem to be understood by the mainline dtc compiler](https://github.com/raspberrypi/linux/issues/3198#issuecomment-527489306), and its error messages are terrible too. 

https://github.com/raspberrypi/linux/issues/3198#issuecomment-528918948 claims it should work, but apparently it doesn't (or broke again, who knows).

We might want to open a new issue if it clearly doesn't work with the upstream `dtc` compiler.

The raspberrypi-specific `dtmerge` tool seems to be able to work with these overlays - I stumbled over https://github.com/kwohlfahrt/nixpkgs/commit/7ba456e500addef74ca30f7bcefecbef1f94ae96, which allows using that for `hardware.deviceTree` instead of `dtc` - we might want to upstream to this nixpkgs.

I did some ground-work in fixing `raspberrypi-tools` to build on x86_64-linux (so I can still cross-compile raspberrypi closures from x86_64 (PR merged in https://github.com/NixOS/nixpkgs/pull/107689, moved to `libraspberrypi` in this PR), but moved over to a Pine64 for the time being.

Happy to review a PR that allows compiling devicetress with dtmerge :-)

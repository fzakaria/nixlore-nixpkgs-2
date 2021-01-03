From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Sun, 03 Jan 2021 18:14:36 +0000
Message-ID: <92708.c753655845@nixpkgs.nixlore.dev>
In-Reply-To: <92708@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#issuecomment-753655845
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @L-as So as to the private headers I think we can do a a bit better, though I feel bad saying so as you've jumped through so many hoops already!
> 
> Anyways, while freeimage might be abandonware, libjpeg-trubo and libtiff (despite incredible confusions with forks, dead websites, similiarly named other things, etc.!!) are still actively maintained. After some digging, the code is at:
> 
>     * https://gitlab.com/libtiff/libtiff
> 
>     * https://github.com/libjpeg-turbo/libjpeg-turbo
> 
> 
> If you could turn the patches into PRs along with an explanation of the issue, that would be much appreciated. We can then fetch the patches from the PR in the meantime. This kicks off process of the issue being resolved one way or the other, as exposing private parts of widely used packages long term is not good.

The patch for libjpeg is simple, and might be accepted since it just makes transupp.c part of the shared library, but the patch for libtiff literally exposes all of its internals, which I doubt that they would accept as a PR. The only way I could see this being fixed upstream, is if the parts freeimage uses are made a public API, but that seems impossible looking at PluginG3.cpp (the only file that needs it), since it uses APIs that are not meant to be used. You could integrate the functionality of PluginG3.cpp into libtiff, but that would require someone to put in effort for something which the libtiff maintainers might not want anyway. The most realistic solution seems to me to be either removing the plugin (not too hard, but unfortunate), or leaving it and also the libtiff patch in, meaning that freeimage will be able to handle an image format for fax machines.

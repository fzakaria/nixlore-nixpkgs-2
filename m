From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Benefits / Discussion of Source Based Derivation for Brave
Date: Fri, 22 Mar 2024 14:01:32 +0000
Message-ID: <258153.c2015174088@nixpkgs.nixlore.dev>
In-Reply-To: <258153@nixpkgs.nixlore.dev>
References: <258153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258153#issuecomment-2015174088
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While skimming over select packages, I realized some are built this way and some aren't. This lead me to pose some questions here for discussion.
> 
>     1. Am I correct in assuming building from source would allow for more systems(even Darwin) to build Brave by separating the derivation from platform specific file formats like .dmg .rpm or .deb?

To be really honest, no. Everyone loves to say that source code is more portable than a precompiled binary, but in reality not everyone has the patience or the resources to ensure their code is indeed portable.

> 
>     2. Was there a specific reason as to why this approach wasn't taken? As a Nix Newbie, I'd like to learn from this.
> 

99% of the time it is because it is too complicated to deal with the original sources.

This happens a lot around confusing codebases or toolling - like NodeJS...

(The other 1% is bootstrap concerns.)

>     3. Would `buildNpmPackage` be a good tool to use to replace the current derivation since brave-core seems to be built with npm?
> 

Be brave and try by yourself! (I couldn't lose the time for this bad joke!)
I am not so courageous.

>     4. What would the cons of this approach be?
> 

The same cons of building anything from sources: ensure the toolchains match, patching and working around some unwarranted suppositions that fail on NixOS, reporting upstream bugs...

>     5. Would this change be something people are interested in?
> 

Yes, but...

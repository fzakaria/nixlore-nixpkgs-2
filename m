From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: only run iso and boot tests on stable branch
Date: Mon, 21 Feb 2022 18:28:30 +0000
Message-ID: <161070.c1047139538@nixpkgs.nixlore.dev>
In-Reply-To: <161070@nixpkgs.nixlore.dev>
References: <161070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161070#issuecomment-1047139538
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The ISO doesn't get used on unstable
> 
> Either I misunderstand, or the sentence is not true.

Ah, that is indeed a bit blunt. I was referring to the ISOs on the site. The 'general' use. I can imagine that there are some people also using the unstable ISOs, though probably significantly less than the stable ones.

> We certainly had cases of the installer tests discovering real issues that were unrelated to the ISOs, though maybe losing those would not be a big deal.

I'm also unsure of the value, but if there is some, another approach is to build `.config.system.build.toplevel` instead of `.config.system.build.isoImage`, so most of the contents of the ISO is build, but the ISO itself is skipped.

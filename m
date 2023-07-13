From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indi: 1.9.8 -> 2.0.2, fix udev and libraw linking, enable Atik, Pentax and SX driver
Date: Thu, 13 Jul 2023 23:37:32 +0000
Message-ID: <243071.c1635057799@nixpkgs.nixlore.dev>
In-Reply-To: <243071@nixpkgs.nixlore.dev>
References: <243071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243071#issuecomment-1635057799
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They would probably welcome a CMake expert to propose a patch...

I am afraid I cannot really be of help there. :sweat_smile:  I'm happy if I understand cmake well enough to fix problems like those here :)

> Technically, we could fetch just my commit with the porting and use a system-provided INDI 2.0.x on nixpkgs. But as far as I know, we usually don't add patches to nixpkgs of not-yet-merged upstream PRs.

Hm, I would argue that for the moment porting your fix from the stellarium PR is better than the status quo. With 1.9.8 Ekos/Kstars is broken, with 2.0.2 stellarium (PHD2 works with both apparently). Arguably Ekos is much more powerful with respect to equipment control than Stellarium is, so I would vote for the minor gamble to introduce some untested INDI in stellarium than keep Ekos broken. What do you think?

EDIT: I've just pushed a commit with @panicgh 's patch applied to stellarium. I you think it's a bad idea we can still remove it again. But at least here is a working version. :slightly_smiling_face:

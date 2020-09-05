From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] qt5: 5.14.2 -> 5.15.0
Date: Sat, 05 Sep 2020 16:05:30 +0000
Message-ID: <96619.c687629903@nixpkgs.nixlore.dev>
In-Reply-To: <96619@nixpkgs.nixlore.dev>
References: <96619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96619#issuecomment-687629903
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we should stick with LTS versions of Plasma if that means we can't upgrade Qt.

Plasma 5.18 is the only version of Plasma that will have support through our support window for NixOS 20.09, so I don't think we have much choice there. Plasma 5.20 won't be released until October, and Plasma 5.19's support window expires shortly after. We don't have the resources to be backporting security patches onto Plasma 5.19 for six months. Qt 5.12 is also an LTS release, with security updates beyond the support window of NixOS 20.09.

The status of different version combinations is:

1. I can't even build Qt 5.15 right now, let alone build anything with it.
2. Plasma 5.18 officially supports Qt 5.12. Plasma 5.18 builds with Qt 5.14, but it's not officially supported upstream and it's very glitchy. (I'm using it right now, but I haven't been able to update my main work machine because it's _so bad_.)
3. Plasma 5.19 supports Qt 5.14 officially. It does not support Qt 5.15, so I expect that combination to be buggy. The support window ends when Plasma 5.20 is released in October. It's too late to update for NixOS 20.09 now, and even if I begged for an exception (which I won't) I can't see how we can support it until NixOS 21.03.

I can't _imagine_ foisting any combination other than Plasma 5.18 + Qt 5.12 on users of NixOS 20.09. The combination is supported upstream and each has LTS support through our support window. I think anything else would be an utter disaster.

Edit:

> If maintaining non-LTS versions (5.19) of Plasma is infeasible, could we instead override the Qt version only for Plasma and keep the system version at 5.15?

_Maybe_. I think we have several custom patches to support Qt 5.14 with various applications, and even though they build, I'm not sure they work right. In general, open source applications are very slow to adapt to new Qt versions, so I don't see any reason we should be so eager. At least, I'd be happier adding the new version and waiting for application maintainers to pin their packages to the new version.

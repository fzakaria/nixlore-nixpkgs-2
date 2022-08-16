From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pip-build-hook.sh: support enableParallelBuilding
Date: Tue, 16 Aug 2022 15:27:56 +0000
Message-ID: <186874.c1216795177@nixpkgs.nixlore.dev>
In-Reply-To: <186874@nixpkgs.nixlore.dev>
References: <186874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186874#issuecomment-1216795177
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh

It seems pretty common that python projects go on to use make, as the most common suggested answer to "how do I build `<x>` python project in parallel" is to prefix MAKEFLAGS to `pip install`.

I should've set this before the build phase not the install phase.

Do you know if there's any standard option that I can set? I couldn't find one.

I think it's better to try to build in parallel with some of the most common options, if there's no standard way, than to not set flags at all, which is what it currently does. It's a little hacky but there is no shortage of that sort of thing in nixpkgs.

I ran into this while using `format = "pyproject";` in #186689 and found that `enableParallelBuilding` did nothing.

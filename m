From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indi: 1.9.8 -> 2.0.2, fix udev and libraw linking, enable Atik, Pentax and SX driver
Date: Thu, 13 Jul 2023 22:56:27 +0000
Message-ID: <243071.c1635030567@nixpkgs.nixlore.dev>
In-Reply-To: <243071@nixpkgs.nixlore.dev>
References: <243071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243071#issuecomment-1635030567
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did the (probably untested, at least there wasn't much feedback yet) port to indi 2.0.x in the PR (first commit) precisely because I wanted to bump INDI in NixOS and then stellarium failed to build... Currently the stellarium PR is stuck because INDI can be built as part of stellarium (if no standalone/system provided INDI is available) and the CMakeFile still needs to be updated to the new INDI. They would probably welcome a CMake expert to propose a patch...

Technically, we could fetch just my commit with the porting and use a system-provided INDI 2.0.x on nixpkgs. But as far as I know, we usually don't add patches to nixpkgs of not-yet-merged upstream PRs. My preferred option would be someone fixing stellarium's CMake file.

From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: 6.8 -> 7.0.2
Date: Fri, 10 Feb 2023 17:25:26 +0000
Message-ID: <215699.c1426117697@nixpkgs.nixlore.dev>
In-Reply-To: <215699@nixpkgs.nixlore.dev>
References: <215699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215699#issuecomment-1426117697
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing you did not follow [the instructions for rebasing smoothly](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging).

As for the patch thing, the [build log shows](https://gist.github.com/GrahamcOfBorg/9a091e9b8c7ae0f90ea1670388631bd0#file-ofborg-eval-lib-tests-L3192) that some script is failing due to `/usr/bin/env` not being present in the sandbox. [`patchShebangs`](https://nixos.org/manual/nixpkgs/unstable/#patch-shebangs.sh) replaces `/usr/bin/env` shebangs with a direct call to the requested interpreter (in this case Perl).

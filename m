From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage cannot cross-compile anymore
Date: Wed, 08 Dec 2021 18:14:32 +0000
Message-ID: <149593.c989055326@nixpkgs.nixlore.dev>
In-Reply-To: <149593@nixpkgs.nixlore.dev>
References: <149593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149593#issuecomment-989055326
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It depends what you mean by cross-compiling. If you mean building using the `binfmt_misc` qemu method then yes, I ran into this yesterday. `LD_PRELOAD` doesn't appear to work with it. But if that's a problem, we should review all uses of `libredirect` because they will have the same issue.

If by cross-compiling  you mean having a different `stdenv.hostPlatform` and `stdenv.targetPlatform`, I'm surprised this doesn't already automatically disable the `checkPhase` and if not, it would surely be fairly easy to detect at eval-time and disable the tests.

Conditionally disabling the tests for the `binfmt_misc` case would be tricky and would introduce an impurity.

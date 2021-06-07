From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyxt: fix darwin build
Date: Mon, 07 Jun 2021 16:13:28 +0000
Message-ID: <126082.c856073294@nixpkgs.nixlore.dev>
In-Reply-To: <126082@nixpkgs.nixlore.dev>
References: <126082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126082#issuecomment-856073294
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed a few more fixes that does the following:

* Add `dontStrip = true` to `nyxt` to fix the Linux build. Stripping results in a crash, likely because the resulting binary is already stripped once in `lispPackages.nyxt`.
* Actually run the `checkPhase`, and make it `installCheckPhase` because it needs to run after `installPhase`. I've also disabled it for Darwin because the test would initialize the GTK runtime, which I suspect would fail on Hydra.
* Add `runHook` as suggested by @r-rmcgibbo

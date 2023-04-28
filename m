From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.mkDerivation: New `intermediates` output
Date: Fri, 28 Apr 2023 16:13:01 +0000
Message-ID: <227985.rc1180592810@nixpkgs.nixlore.dev>
In-Reply-To: <227985.rc1180216314@nixpkgs.nixlore.dev>
References: <227985@nixpkgs.nixlore.dev> <227985.rc1180216314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227985#discussion_r1180592810
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/haskell/incremental/default.nix b/pkgs/test/haskell/incremental/default.nix
> @@ -0,0 +1,35 @@
> +# Demonstration of incremental builds for Haskell. Useful for speeding up CI.

Hm. We could add a check to the `buildPhase` to make sure that `find dist/build | wc -l` is positive, or something? I'm open to suggestions here.

The nice thing about incremental builds in general is that they degrade gracefully — the build works just as well without the intermediates, it's just slower.

In any case, this test _does_ confirm that the code to copy the intermediate artifacts doesn't _break_ the build.

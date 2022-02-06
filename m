From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixosTests.nixos-test-driver: init
Date: Sun, 06 Feb 2022 09:15:13 +0000
Message-ID: <157161.rc800150359@nixpkgs.nixlore.dev>
In-Reply-To: <157161.patch.773ef3690c2e@nixpkgs.nixlore.dev>
References: <157161@nixpkgs.nixlore.dev> <157161.patch.773ef3690c2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157161#discussion_r800150359
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/run_mutmut.sh b/nixos/lib/test-driver/run_mutmut.sh
> @@ -0,0 +1,12 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -I nixpkgs=../../.. -p black python3Packages.mutmut python3Packages.coverage -i bash

we could wrap this script using wrapProgram, adding all the runtime-dependencies to the PATH, moreover passing the to be mutated path using an argument, and use wrapPrograms -set to set it to the path.

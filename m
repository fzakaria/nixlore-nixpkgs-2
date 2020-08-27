From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] charliecloud: 0.12 -> 0.18
Date: Thu, 27 Aug 2020 18:45:55 +0000
Message-ID: <95888.rc478623868@nixpkgs.nixlore.dev>
In-Reply-To: <95888.r476984597@nixpkgs.nixlore.dev>
References: <95888@nixpkgs.nixlore.dev> <95888.r476984597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95888#discussion_r478623868
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/charliecloud/test.sh b/pkgs/applications/virtualization/charliecloud/test.sh
> @@ -0,0 +1,42 @@
> +#/bin/env bash

Having a test is nice, but it is probably not so useful when they are not run automatically. Such tests tend to get stale over time.

What you could do in another PR when this one is merged, if you are interested in putting in the time, is write a NixOS test. If you are not familiar with NixOS tests, they run in a VM and therefore provide the opportunity to set up a real testing environment. E.g., you could automatically set up a Docker registry in the test (there is already a NixOS test that does this, that can be used for inspiration, `nixos/tests/docker-registry.nix`) and then test charliecloud against that registry.

Then that test could be added to `passthru.tests` in this derivation and it would be run automatically by ofborg and Hydra.

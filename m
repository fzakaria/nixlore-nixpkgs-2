From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.tensorflow: fix build on aarch64-darwin
Date: Tue, 29 Nov 2022 10:00:49 +0000
Message-ID: <203417.rc1034537532@nixpkgs.nixlore.dev>
In-Reply-To: <203417.rc1034123443@nixpkgs.nixlore.dev>
References: <203417@nixpkgs.nixlore.dev> <203417.rc1034123443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203417#discussion_r1034537532
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/prefetcher.sh b/pkgs/development/python-modules/tensorflow/prefetcher.sh
> @@ -1,6 +1,6 @@
>  #!/usr/bin/env bash
>  
> -version="2.9.1"
> +version="2.9.3"

@veprbl
Good question. As said, I am neither a tensorflow user, nor one of the tensorflow maintainers so I don't fully understand the structure with the given constraints.

~~Which version should this match? Should version in prefetcher.sh == version in binary-hashes.nix?~~

Edit: prefetcher.sh generates binary-hashes.nix. So the version in prefetcher.sh should be equal to which other version, tensorboard?

My guess is that it probably works due to this pr https://github.com/NixOS/nixpkgs/pull/198321 which relaxes version constraints.

The current build succeeds on my aarch64-darwin machine.

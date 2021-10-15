From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Netfilter packages/updates
Date: Fri, 15 Oct 2021 15:32:40 +0000
Message-ID: <140994.rc729924311@nixpkgs.nixlore.dev>
In-Reply-To: <140994.patch.ec40b49dbbcc@nixpkgs.nixlore.dev>
References: <140994@nixpkgs.nixlore.dev> <140994.patch.ec40b49dbbcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140994#discussion_r729924311
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nftables.nix b/nixos/tests/nftables.nix
> @@ -0,0 +1,52 @@
> [...]
> +      environment.variables = { NFT = "${nftables}/bin/nft"; };
> +
> +      boot.kernelModules = [ "br_netfilter" ];
> +    };
> +
> +    testScript = ''
> +      machine.succeed("cp -r ${tests} ~/tests")
> +      machine.succeed("cd ~/tests && ./run-tests.sh -v")

Why is this copied instead of running it from the store?
Why are all the tests patched to include a shebang? Can't this script run them otherwise?

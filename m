From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cbqn: init at unstable-2021-08-24
Date: Sun, 26 Sep 2021 12:02:31 +0000
Message-ID: <135665.rc716193658@nixpkgs.nixlore.dev>
In-Reply-To: <135665.patch.7ba64f592c12@nixpkgs.nixlore.dev>
References: <135665@nixpkgs.nixlore.dev> <135665.patch.7ba64f592c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135665#discussion_r716193658
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cbqn/default.nix b/pkgs/development/interpreters/cbqn/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +        cp BQN $out/bin
> +        ln -s $out/bin/BQN $out/bin/bqn
> +      '';
> +
> +      doCheck = true;
> +      checkPhase = ''
> +        # Implement a very rudimentary smoke test
> +        echo "'w'+↕4" | ./BQN | grep "wxyz"

Why not move this into `installCheckPhase` or a `passthru.tests` thing? Then we'd be able to have `doCheck = testsuitePasses` instead and save some of the `rg`-complication below.

From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests/k3s: add a single-node docker test, tweak the existing test
Date: Mon, 25 Oct 2021 14:21:42 +0000
Message-ID: <142706.rc735651676@nixpkgs.nixlore.dev>
In-Reply-To: <142706.patch.3c61779d5c15@nixpkgs.nixlore.dev>
References: <142706@nixpkgs.nixlore.dev> <142706.patch.3c61779d5c15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142706#discussion_r735651676
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s-docker.nix b/nixos/tests/k3s-docker.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +    testScript = ''
> +      start_all()
> +
> +      machine.wait_for_unit("k3s")
> +      machine.succeed("k3s kubectl cluster-info")
> +      machine.fail("sudo -u noprivs k3s kubectl cluster-info")
> +      # machine.succeed("k3s check-config") # fails with the current nixos kernel config, uncomment once this passes

I'd add a `FIXME:` notation and move comment line to above to make it clearer.

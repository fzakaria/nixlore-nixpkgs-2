From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wandb: init at 0.12.7
Date: Wed, 10 Nov 2021 16:06:20 +0000
Message-ID: <138474.rc746741409@nixpkgs.nixlore.dev>
In-Reply-To: <138474.rc722166991@nixpkgs.nixlore.dev>
References: <138474@nixpkgs.nixlore.dev> <138474.rc722166991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138474#discussion_r746741409
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    sha256 = "08m6mcskmv4cp4zm53cqgbnbwlk7jlqsrq1gxbwzsqwngw2hcwjq";
> +  };
> +
> +  # The wandb requirements.txt does not distinguish python2/3 dependencies. We
> +  # need to drop the subprocess32 dependency when building for python3.
> +  patchPhase = lib.optional python.isPy3 ''
> +    sed -i 's/^subprocess32>=.*//' requirements.txt
> +  '';

Was the `postPatch` change important?

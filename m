From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Fri, 04 Jun 2021 13:27:02 +0000
Message-ID: <125418.rc645569882@nixpkgs.nixlore.dev>
In-Reply-To: <125418.rc645365619@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.rc645365619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r645569882
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/lib/machine.py b/nixos/lib/test-driver/lib/machine.py
> @@ -0,0 +1,868 @@
> [...]
> +            stderr=subprocess.STDOUT,
> +            shell=True,
> +            cwd=state_dir,
> +            env=self.build_environment(state_dir, shared_dir),
> +        )
> +
> +
> +class NixStartScript(BaseStartCommand):

It's a special property of the nix script that the name can be extracted the way we do here.

It would not necessarily apply to any other such start command.

Having this as property makes the calling code simpler and more parallel to the vlans calling code.

I highly value analogeous code, so I had no choice but to factore this into the class.

But since this particular extraction is a special (logical) property of the nix script only, it actually makes sense.

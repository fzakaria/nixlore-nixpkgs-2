From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Fri, 04 Jun 2021 15:55:08 +0000
Message-ID: <125418.rc645681923@nixpkgs.nixlore.dev>
In-Reply-To: <125418.rc645365619@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.rc645365619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r645681923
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

> does this make sense?

Not really, since the test driver is not the VM-launching-script / machine domain (but the driver domain). And it _should_ not have that oversight. It's mixing domains. The driver domain should not care whether it's a nix script or anything else that can appropriately launch a VM for its purposes.

Note, that the driver has absolutely no (other) logic that interacts with the script. That is all encapsulated in the script class.

Does that make sense, in turn? :wink:

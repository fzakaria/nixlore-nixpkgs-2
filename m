From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Fri, 04 Jun 2021 07:50:21 +0000
Message-ID: <125418.rc645365619@nixpkgs.nixlore.dev>
In-Reply-To: <125418.patch.c4c1647b08eb@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.patch.c4c1647b08eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r645365619
X-GitHub-Login: tfc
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

unfortunately i don't see why this should not be a free function, when there is basically only one place where it could be called once and then the return value would be put into the name field of machine.

From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Fri, 04 Jun 2021 13:38:11 +0000
Message-ID: <125418.rc645577847@nixpkgs.nixlore.dev>
In-Reply-To: <125418.rc645365619@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.rc645365619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r645577847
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

The test driver class has all the domain specific oversight that we are starting nix-related scripts where you can parse the actual machine name out of the command name. therefore i think that the `machine_name` function could be a local function in the driver module so that it can instantiate `Machine` instances right from the start with a correct name, so we don't need any class hierarchies to model that. does this make sense?

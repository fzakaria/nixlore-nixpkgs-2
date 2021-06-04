From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Fri, 04 Jun 2021 07:40:21 +0000
Message-ID: <125418.rc645359487@nixpkgs.nixlore.dev>
In-Reply-To: <125418.patch.75750bc905bd@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.patch.75750bc905bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r645359487
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/lib/driver.py b/nixos/lib/test-driver/lib/driver.py
> @@ -0,0 +1,177 @@
> [...]
> +
> +        @atexit.register
> +        def clean_up() -> None:
> +            with self.log.nested("cleaning up"):
> +                for machine in self.machines:
> +                    if not machine.release():
> +                        continue
> +                    self.log(f"killed {machine.name} (pid {machine.pid})")

this is only a nitpick, but you don't even need the `continue` if you invert the condition and put the log into the true branch.

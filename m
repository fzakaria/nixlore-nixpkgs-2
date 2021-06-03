From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Thu, 03 Jun 2021 21:34:20 +0000
Message-ID: <125418.rc645139870@nixpkgs.nixlore.dev>
In-Reply-To: <125418.rc644549262@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.rc644549262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r645139870
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/lib/driver.py b/nixos/lib/test-driver/lib/driver.py
> @@ -0,0 +1,256 @@
> [...]
> +                machine.start()
> +
> +    def join_all(self) -> None:
> +        with self.log.nested("waiting for all VMs to finish"):
> +            for machine in self.machines:
> +                machine.wait_for_shutdown()
> +
> +    def create_vlan(self, vlan_nr: str) -> Tuple[str, str, "subprocess.Popen[bytes]", Any]:

`VLan` is now a proper object, just as `StartCommand` and `Machine`. :smile:

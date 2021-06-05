From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Sat, 05 Jun 2021 17:31:23 +0000
Message-ID: <125418.rc646015752@nixpkgs.nixlore.dev>
In-Reply-To: <125418.patch.75750bc905bd@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.patch.75750bc905bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r646015752
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/lib/driver.py b/nixos/lib/test-driver/lib/driver.py
> @@ -0,0 +1,165 @@
> [...]
> +        vlan_symbols = {
> +            f"vlan{v.nr}": self.vlans[idx] for idx, v in enumerate(self.vlans)
> +        }
> +        print(
> +            "Available Symbols:\n    "
> +            + ", ".join(map(lambda m: m.name, self.machines))
> +            + "  -  "
> +            + ", ".join(map(lambda v: f"vlan{v.nr}", self.vlans))

unfortunately this makes not much sense to me. why would i want to manage the lans myself? i want them to be just wired so i can fire up any vm whenever i want. please just implement the vlan class in a way that it runs the process in the constructor and then we're done with vlans. vlans are cheap.

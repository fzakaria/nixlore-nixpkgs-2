From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Sun, 06 Jun 2021 09:23:06 +0000
Message-ID: <125418.rc646103041@nixpkgs.nixlore.dev>
In-Reply-To: <125418.rc646015752@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.rc646015752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r646103041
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

you did more than just refactor the code, and now you find reasons for it a posteriori. "The network lie" was part of the interface before and changing that in a refactoring doesn't make sense to me. There is also no reason to change this at all.

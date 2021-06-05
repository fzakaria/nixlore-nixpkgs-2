From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Sat, 05 Jun 2021 18:57:35 +0000
Message-ID: <125418.rc646024190@nixpkgs.nixlore.dev>
In-Reply-To: <125418.rc646015752@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.rc646015752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r646024190
X-GitHub-Login: blaggacao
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

Alright, then I'll rather give you a specific reason to your question:

> why would i want to manage the lans myself?

In this refactoring is included the goal of doing away with semantical imprecision and to improve the UX.

- `start_all` in it's previous form technically was a lie. For this refactoring it is irrelevant if people have become accustomed to that lie. It _must_ go away. And as previously explained, the alternative `start_guests` is arguably worse in terms of continuity only to introduce `start_all` at a later stage, again.
- there has never been any explicit (enough) notion of the vlans. If you where new to the testing infrastructure, it has been easy to overlook what's going on with regard to vlans. (I speak with the authority of my own experience, here)

Both of the above points are sufficiently addressed by this refactoring. Reverting it, would re-introduce those issues and partially invalidate the goals of this refactoring.

From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Sat, 05 Jun 2021 17:42:13 +0000
Message-ID: <125418.rc646016848@nixpkgs.nixlore.dev>
In-Reply-To: <125418.rc646015752@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.rc646015752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r646016848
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

I don't agree that this should take place in a pull request that ought to refactor the nixos integration test driver as prior work towards having nice tmux-vm-tabs.

if you want to introduce new fun concepts, then please do that in follow-up pull requests. i am totally open to new concepts, but what happens here in this PR is feature creep.

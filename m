From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Fri, 04 Jun 2021 01:29:16 +0000
Message-ID: <125418.rc645230058@nixpkgs.nixlore.dev>
In-Reply-To: <125418.rc645146698@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.rc645146698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r645230058
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/lib/driver.py b/nixos/lib/test-driver/lib/driver.py
> @@ -0,0 +1,175 @@
> [...]
> +        ]
> +
> +        def cmd(scripts):
> +            for s in scripts:
> +                yield NixStartScript(s)
> +
> +        self.machines = [
> +            self.log(f"creating VM '{cmd.machine_name}'") and

Thought about it, definitly it wold be awkward if those already had the `[machine MSC]` prefix. Same with cvlan creation so I'll leave them here. Is a bit awkward but doesn't hurt and I wanted to keep it compact so that this driver init does not come along more complex than it actually is.

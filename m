From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Sat, 05 Jun 2021 17:34:57 +0000
Message-ID: <125418.rc646016159@nixpkgs.nixlore.dev>
In-Reply-To: <125418.rc646015464@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.rc646015464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r646016159
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/lib/driver.py b/nixos/lib/test-driver/lib/driver.py
> @@ -0,0 +1,165 @@
> [...]
> +            for s in scripts:
> +                yield NixStartScript(s)
> +
> +        self.machines = [
> +            machine_class(
> +                start_command=cmd,
> +                keep_vm_state=keep_vm_state,
> +                name=cmd.machine_name,

I think I'd best refer you to the [start command domain docstring](https://github.com/NixOS/nixpkgs/pull/125418/files#diff-a850f8c1b6b1948f67017a2eaff91fd44de10465cc65c2c8a7795ad29a06024eR1-R3). I hope it's clear why the way it's implemented is imperative (not technically, but logically)

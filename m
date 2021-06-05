From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Sat, 05 Jun 2021 17:43:42 +0000
Message-ID: <125418.rc646016951@nixpkgs.nixlore.dev>
In-Reply-To: <125418.rc646015464@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.rc646015464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r646016951
X-GitHub-Login: tfc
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

ok. i don't agree at all that it should be structured like this (my reasons being the same as before, and not having seen advantages of having it like this). can we please revert to the command line assembly being a plain function and remove the `NixStartScript` class, too?

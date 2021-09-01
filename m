From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos test ref/05 class ify test driver
Date: Wed, 01 Sep 2021 09:42:18 +0000
Message-ID: <126713.rc700052728@nixpkgs.nixlore.dev>
In-Reply-To: <126713.rc692999571@nixpkgs.nixlore.dev>
References: <126713@nixpkgs.nixlore.dev> <126713.rc692999571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126713#discussion_r700052728
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -245,110 +229,252 @@ def _perform_ocr_on_screenshot(
> [...]
> -        if "netFrontendArgs" in args:
> -            net_frontend += "," + args["netFrontendArgs"]
> +class NixStartScript(StartCommand):
> +    """A start script from nixos/modules/virtualiation/qemu-vm.nix
> +    that also satisfies the requirement of the BaseStartCommand.
> +    These nix command have the particular charactersitic that the
> +    machine name can be extracted out of them via a regex match.
> +    (Admittedly a _very_ implicit contract, evtl. TODO fix)

We could change the `startScripts` argument type from `[Path]` to `[(MachineName, Path)]` where `MachineName` is a `String`. The real machine name could then be injected at buildtime by Nix to the Python driver. The Python driver could then sanitize this machine name to create a valid Python variable name (`. -> _`, `pass -> pass_`, ... ). (This would also allow us to create a nice helping message to indicate the machine name transformation that has been applied.) 
Moreover, the real machine name could still be used as keys in the `machines` dict.

I could address this in a followup PR.

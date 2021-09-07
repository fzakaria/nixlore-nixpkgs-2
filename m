From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos test ref/05 class ify test driver
Date: Tue, 07 Sep 2021 21:02:02 +0000
Message-ID: <126713.rc703827475@nixpkgs.nixlore.dev>
In-Reply-To: <126713.rc692999571@nixpkgs.nixlore.dev>
References: <126713@nixpkgs.nixlore.dev> <126713.rc692999571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126713#discussion_r703827475
X-GitHub-Login: roberth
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

:+1: on scoping this out.

It'd be nice to have a new NixOS option `system.labels = mkOption {type = json;}` for the "sole" purpose of being written to a file `$toplevel/labels.json`. A nice interface for passing data from `config` to NixOS 'consumers'. The name borrows from k8s, fwiw. Not `system.`_`nixos`_`.labels` because `nix-darwin` should be able to do the same.

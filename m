From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos test ref/05 class ify test driver
Date: Fri, 03 Sep 2021 06:13:12 +0000
Message-ID: <126713.rc701610725@nixpkgs.nixlore.dev>
In-Reply-To: <126713.rc692999571@nixpkgs.nixlore.dev>
References: <126713@nixpkgs.nixlore.dev> <126713.rc692999571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126713#discussion_r701610725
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

My bad, i actually forgot the machine has a name in the node attribute set! So, i agree we don't need to sanitize it since the caller could have to choose a name which is also a valid Python identifier.

However, instead of parsing the outpath, i think we could still pass the machine name as script arguments.

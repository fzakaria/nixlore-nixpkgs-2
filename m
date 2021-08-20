From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos test ref/05 class ify test driver
Date: Fri, 20 Aug 2021 14:39:01 +0000
Message-ID: <126713.rc692999571@nixpkgs.nixlore.dev>
In-Reply-To: <126713.patch.5c666cdf6261@nixpkgs.nixlore.dev>
References: <126713@nixpkgs.nixlore.dev> <126713.patch.5c666cdf6261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126713#discussion_r692999571
X-GitHub-Login: blaggacao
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

@roberth I'd like to get your eyes back on deck here, since this is our angle of approach (for not to say "attack" :wink:) to solve the additional restriction on hostnames over RFC dns lables.

We can't fix that without fixing the way that the hostnames are recovered from within the test driver. (What about FQDN's with clashing host labels?)

Once fixed, this entire class should go away.

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos test ref/05 class ify test driver
Date: Wed, 01 Sep 2021 10:29:30 +0000
Message-ID: <126713.rc700086105@nixpkgs.nixlore.dev>
In-Reply-To: <126713.rc692999571@nixpkgs.nixlore.dev>
References: <126713@nixpkgs.nixlore.dev> <126713.rc692999571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126713#discussion_r700086105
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

Let's avoid full-on "sanitization" though. It'd be something that the caller has to learn and something we may have to break in the future. If we require the caller to use python identifiers in the `machines` attrset, they're still free to set `network.hostName`.
We can default the `network.hostName` to the python identifier, with `_` swapped for `-`. If you consider that sanitization, then touché, but it is well delineated because python identifiers are quite restrictive. Hostnames, in contrast, can have both `.` and `-`, making the reverse translation non-injective. That would make me sad :(. At least we can take this simplified view, because we're only talking about a default value. Restrictions on the first character make the picture more complicated, which is why it's great to defer the final naming decisions to the user, who already has to deal with restrictions anyway. And those are the restrictions that are inherent to _their_ test, not the restrictions we try to predict.

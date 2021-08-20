From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos test ref/05 class ify test driver
Date: Fri, 20 Aug 2021 14:41:29 +0000
Message-ID: <126713.rc693001411@nixpkgs.nixlore.dev>
In-Reply-To: <126713.patch.5c666cdf6261@nixpkgs.nixlore.dev>
References: <126713@nixpkgs.nixlore.dev> <126713.patch.5c666cdf6261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126713#discussion_r693001411
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -245,110 +229,252 @@ def _perform_ocr_on_screenshot(
> [...]
> -                    + hda_path
> -                    + ",werror=report,if=none "
> -                    + "-device scsi-hd,drive=hda "
> +
> +class LegacyStartCommand(StartCommand):
> +    """used in some places to create an ad-hoc machine instead of
> +    using nix test instrumentation + module system for that purpose.
> +    Legacy.

I presume it shall be always preferable to declare a machine configuration through nix functions rather than rely on a opaque driver interface, here.

We might need to discuss a plan to transition away from it's usage via `create_machine`?

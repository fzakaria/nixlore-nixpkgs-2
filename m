From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-daemon: make checkConfig fully disable nix.conf validation
Date: Mon, 28 Feb 2022 03:05:42 +0000
Message-ID: <161124.c1053830155@nixpkgs.nixlore.dev>
In-Reply-To: <161124@nixpkgs.nixlore.dev>
References: <161124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161124#issuecomment-1053830155
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see much point in checking just for unknown settings

https://github.com/NixOS/nixpkgs/blob/9363ec256daa0e2b1e51ff124c27e96156d9837c/nixos/modules/services/misc/nix-daemon.nix#L74-L75
It is unforeseeable how errors will be categorized in new Nix versions so the error and warning categories are combined in the validation. The check for "error: unknown settings" is done because the Nix binary does not unambiguously distinguish between syntax errors and invalid data. It was chosen to match the module system behavior when undeclared options are used in the config.

In addition, the "unknown settings" warning is deterministic which is important for debugging as the Nix module is invariably blocking.

I do acknowledge that it is sometimes necessary to disable the validation phase completely and the Nix module currently does not provide this compatibility.

> you wouldn't expect one to happen with `checkConfig = false`.

You are right, I overlooked this on my part. The name of the option is misleading and does not convey what it actually does. I think it can be rewritten as ternary state enum(full, minimal, none) or something similar to reflect its real scope. What do you think?

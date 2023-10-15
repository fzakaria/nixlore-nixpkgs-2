From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ayatana-indicators: init messaging indicator, module, test
Date: Sun, 15 Oct 2023 08:03:38 +0000
Message-ID: <243476.rc1359807274@nixpkgs.nixlore.dev>
In-Reply-To: <243476.rc1359752775@nixpkgs.nixlore.dev>
References: <243476@nixpkgs.nixlore.dev> <243476.rc1359752775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243476#discussion_r1359807274
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ayatana-indicators.nix b/nixos/tests/ayatana-indicators.nix
> @@ -0,0 +1,58 @@
> [...]
> +    machine.wait_for_x()
> +
> +    # Desktop environment should reach graphical-session.target
> +    machine.wait_for_unit("graphical-session.target", "${user}")
> +
> +    # Ayatana target must be reached, the graphical session is responsible for starting this(?)
> +    # I'm not sure if any WM/DE aside from Lomiri does this, so starting manually for now.
> +    machine.systemctl("start ayatana-indicators.target", "${user}")

You're right in that the desktop environment should launch this user target, upstream expects them to handle startup in this way. Currently only Lomiri does AFAIK but it's not fully packaged yet, and *someone* has to start it *somewhere*.

We could make it be unconditionally brought up by any DE, disregarding whether or not they support it. Not sure if I like that idea though, since actually getting any use out of them *requires* support for them by the DE. See OCR suggesting for details on this.

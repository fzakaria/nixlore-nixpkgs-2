From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ayatana-indicators: init messaging indicator, module, test
Date: Mon, 27 Nov 2023 13:47:48 +0000
Message-ID: <243476.rc1406188076@nixpkgs.nixlore.dev>
In-Reply-To: <243476.rc1406066730@nixpkgs.nixlore.dev>
References: <243476@nixpkgs.nixlore.dev> <243476.rc1406066730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243476#discussion_r1406188076
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ayatana-indicators.nix b/nixos/tests/ayatana-indicators.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +    # Let all indicator services do their startups, potential post-launch crash & restart cycles so we can properly check for failures
> +    # Not sure if there's a better way of awaiting this without false-positive potential
> +    machine.sleep(10)
> +
> +    # Now check if all indicator services were brought up successfully
> +  '' + runCommandPerIndicatorService (service: ''
> +    machine.wait_for_unit("${service}", "${user}")

It is configured with a 900 second timeout.

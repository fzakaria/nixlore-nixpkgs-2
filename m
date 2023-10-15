From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ayatana-indicators: init messaging indicator, module, test
Date: Sun, 15 Oct 2023 03:58:17 +0000
Message-ID: <243476.rc1359753066@nixpkgs.nixlore.dev>
In-Reply-To: <243476.patch.84605b10088d@nixpkgs.nixlore.dev>
References: <243476@nixpkgs.nixlore.dev> <243476.patch.84605b10088d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243476#discussion_r1359753066
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ayatana-indicators.nix b/nixos/tests/ayatana-indicators.nix
> @@ -0,0 +1,58 @@
> [...]
> +    # Ayatana target must be reached, the graphical session is responsible for starting this(?)
> +    # I'm not sure if any WM/DE aside from Lomiri does this, so starting manually for now.
> +    machine.systemctl("start ayatana-indicators.target", "${user}")
> +    machine.wait_for_unit("ayatana-indicators.target", "${user}")
> +
> +    # Let all services do their startups, wait for potential post-launch crashes & crash-restart cycles to be done
> +    # Not sure if there's a better way of awaiting this
> +    machine.sleep(10)

you shouldn't really need this and usually only wait for services specif to your test, and the test also won't crash if some random systemd unit not related to your test script dies so I don't really see a benefit

From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ayatana-indicators: init messaging indicator, module, test
Date: Mon, 27 Nov 2023 12:05:41 +0000
Message-ID: <243476.rc1406063894@nixpkgs.nixlore.dev>
In-Reply-To: <243476.patch.84605b10088d@nixpkgs.nixlore.dev>
References: <243476@nixpkgs.nixlore.dev> <243476.patch.84605b10088d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243476#discussion_r1406063894
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ayatana-indicators.nix b/nixos/tests/ayatana-indicators.nix
> @@ -0,0 +1,71 @@
> [...]
> +    machine.wait_for_x()
> +
> +    # Desktop environment should reach graphical-session.target
> +    machine.wait_for_unit("graphical-session.target", "${user}")
> +
> +    # MATE relies on XDG autostart to bring up the indicators.
> +    # Not sure *when* XDG autostart fires them up, and awaiting pgrep success seems to misbehave?
> +    machine.sleep(10)

flaky tests are very annoying on hydra, and this one is very much affected by the current workload of the host. Is it possible to await the mate user shell or a dummy XDG autostart target?

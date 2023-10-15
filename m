From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ayatana-indicators: init messaging indicator, module, test
Date: Sun, 15 Oct 2023 09:35:15 +0000
Message-ID: <243476.rc1359842543@nixpkgs.nixlore.dev>
In-Reply-To: <243476.rc1359753066@nixpkgs.nixlore.dev>
References: <243476@nixpkgs.nixlore.dev> <243476.rc1359753066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243476#discussion_r1359842543
X-GitHub-Login: OPNA2608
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

Comment is referring to the individual indicator services. `wait_for_unit` can't handle situations where a service launches fine, but crashes some time post-launch - it just looks at whatever the state is at the time. I've seen this happen with some of the indicators if wrapping or expected system services are missing, making the test give a false positive.

In addition, I can't figure out the best unit to await for the services being XDG autostarted, so more waiting there. Would be more than happy about better solution for this!

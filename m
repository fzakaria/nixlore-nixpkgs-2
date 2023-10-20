From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ayatana-indicators: init messaging indicator, module, test
Date: Fri, 20 Oct 2023 12:21:22 +0000
Message-ID: <243476.rc1366902137@nixpkgs.nixlore.dev>
In-Reply-To: <243476.rc1359752775@nixpkgs.nixlore.dev>
References: <243476@nixpkgs.nixlore.dev> <243476.rc1359752775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243476#discussion_r1366902137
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

So, MATE currently relies on XDG autostart to bring these up. The fact that it should use the SystemD target instead has been brought up upstream by Ayatana devs, but hasn't been addressed yet: https://github.com/mate-desktop/mate-indicator-applet/issues/63

I've added a (hacky) initial check to see if the XDG autostarting works, followed by `pkill`ing all of the indicator processes and testing the SystemD target way - to check how startup is expected to be done, and in case the user prefers to handle it that way. For now, until there's a DE that starts them via the target, this seems to me like the best way of handling it.

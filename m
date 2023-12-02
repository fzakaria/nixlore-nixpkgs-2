From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ayatana-indicators: init messaging indicator, module, test
Date: Sat, 02 Dec 2023 11:50:29 +0000
Message-ID: <243476.rc1412788308@nixpkgs.nixlore.dev>
In-Reply-To: <243476.rc1406063894@nixpkgs.nixlore.dev>
References: <243476@nixpkgs.nixlore.dev> <243476.rc1406063894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243476#discussion_r1412788308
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

Great exploration of the problem space. Even forcing coredumpctl to have a look wouldn't work unless we can guarantee a deficit would have caused a coredump by then. `rg '\.sleep\(.*\)' -o | cut -d: -f2 | sort | uniq -c` reveals to me that 10 seconds is a pretty common wait time, so lets stick with it.

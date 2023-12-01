From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ayatana-indicators: init messaging indicator, module, test
Date: Fri, 01 Dec 2023 22:50:31 +0000
Message-ID: <243476.rc1412638783@nixpkgs.nixlore.dev>
In-Reply-To: <243476.rc1406063894@nixpkgs.nixlore.dev>
References: <243476@nixpkgs.nixlore.dev> <243476.rc1406063894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243476#discussion_r1412638783
X-GitHub-Login: OPNA2608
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

We could instead `wait_until_succeeds("pgrep [...]")` below, and I would *like* the idea of not relying on `sleep()`s at all, but in my testing not `sleep()`ing anywhere will blow past *all* starts-but-immediately-segfaults situations. Even checking `coredumpctl` will report no errors, *unless* we `sleep()` to let it catch up with handling the coredumps.

Edit: [Here](https://github.com/NixOS/nixpkgs/files/13532486/ayatana-indicator-messages-vmtest-falsepositive.log) is an example where I intentionally break `ayatana-indicator-messages` to not find its required schema and modify the VM test to not use any `sleep()`s.

- `wait_until_succeeds("pgrep [...]")` succeeds, despite systemd working on handling a coredump of the XDG autostarted process
- `succeed("pkill [...]")` succeeds, presumably interrupting the coredump handling completely
- `wait_for_unit("${service}")` succeeds, either while a coredump of the systemd service gets handled or because the service got auto-restarted by systemd
- `fail("coredumpctl --json=short | grep 'ayatana-indicator'")` succeeds, presumably because there hasn't been any time to register any coredumps

I'd prefer to use `sleep()`s between some steps to make sure the test steps are less likely to *lie* to me, unless you have any ideas for how to handle this?

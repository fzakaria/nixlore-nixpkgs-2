From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: stop reading from /etc/systemd-mutable
Date: Mon, 15 Feb 2021 21:59:10 +0000
Message-ID: <112891.c779466375@nixpkgs.nixlore.dev>
In-Reply-To: <112891@nixpkgs.nixlore.dev>
References: <112891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112891#issuecomment-779466375
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree with @svanderburg that `/run/systemd/system` is no adequate replacement for `systemd-mutable`.

Why is it not possible to have something in the activation script / on-boot-script restoring from `/var/lib/…` into `/run/systemd/system`?

> Making `/etc/systemd/system` mutable isn't directly compatible with the current `environment.etc` architecture:
> Mutable directories are only created for parents of `environment.etc` entries (defined at eval time), but the contents of `systemd/system` can only be determined at [build time](https://github.com/NixOS/nixpkgs/blob/a0b10452c6a06c493701391035adea999e90786b/nixos/modules/system/boot/systemd-lib.nix#L121).
> This can be fixed or worked around, although we lose some of the simplicity of the current design.

Yeah, I wouldn't want to make the design inside /etc/systemd/system more complicated. 

Suddenly, NixOS activation would need to care about something else creating files in there, which is calling for trouble.

Assembling the contents at eval time, and being able to easily switch to the next generation without having to worry about other files that might have been created by other tools sounds like an advantage to me.

> What do you think about just re-enabling `/usr/lib/systemd` as a config dir, instead of `systemd-mutable`?

We don't have anything in `/usr` except `/usr/bin/env` - which is only there as shebangs usually expect `/usr/bin/env` - I don't think we should/can introduce more in `/usr`.

Also, `/usr/lib/systemd/system` would in priority come after `/etc/systemd/system`.

Traditionally, `/run/systemd/system` is used for units created at runtime, `/etc/systemd/system` by the administrator/config management tool, and `/usr/lib/systemd/system` by the distribution package manager.
In NixOS, the package manager also /is/ your config management tool, so having `/etc/systemd/system` managed by NixOS (and no  `/usr/lib/systemd/system`) makes kinda sense.

Dysnomia and other "imperative service management tools" like https://github.com/erikarvstedt/extra-container sidestep some of this. IMHO, having these tools write to a more ephemeral location (like `/run/systemd/system`), accompanied by a script restoring it from a well-documented state location on disk (such as `/var/lib/dysnomia`) feels more predictable and canonical to me.

It's certainly preferrable over having the systemd shipped with NixOS (and other nix-built projects linking against systemd) having a undocumented path baked in.

If you really don't want to implement such a restore-on-startup logic, you could maintain an alternative `systemd.package` reading from this path too (and NixOS modules enabling dysnomia etc. can set this), but I don't want vanilla `systemd` having these quirks baked in by default.

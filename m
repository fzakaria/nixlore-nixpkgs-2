From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: stop reading from /etc/systemd-mutable
Date: Mon, 15 Feb 2021 15:12:48 +0000
Message-ID: <112891.c779284105@nixpkgs.nixlore.dev>
In-Reply-To: <112891@nixpkgs.nixlore.dev>
References: <112891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112891#issuecomment-779284105
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @svanderburg that `/run/systemd/system` is no adequate replacement for `systemd-mutable`.

Making `/etc/systemd/system` mutable isn't directly compatible with the current `environment.etc` architecture:
Mutable directories are only created for parents of `environment.etc` entries (defined at eval time), but the contents of `systemd/system` can only be determined at [build time](https://github.com/NixOS/nixpkgs/blob/a0b10452c6a06c493701391035adea999e90786b/nixos/modules/system/boot/systemd-lib.nix#L121).
This can be fixed or worked around, although we lose some of the simplicity of the current design.

The impact on activation script performance (with an empty system config) is the following:
In addition to the ~100 `/etc` leaf files, the etc setup would have to traverse ~200 extra unit files in `systemd/system`, both below `/etc` (for cleanup) and below `/nix/store/...-system-units` (for linking).
Although this is might be negligible in itself, system activation is on the hot path for booting and updating and should be optimized where possible.

What do you think about just re-enabling `/usr/lib/systemd` as a config dir, instead of `systemd-mutable`?

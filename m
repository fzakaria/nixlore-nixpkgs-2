From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Sun, 28 Feb 2021 22:51:08 +0000
Message-ID: <101071.rc584374591@nixpkgs.nixlore.dev>
In-Reply-To: <101071.rc583492076@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.rc583492076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r584374591
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2105.xml b/nixos/doc/manual/release-notes/rl-2105.xml
> @@ -662,6 +662,24 @@ self: super:
> [...]
> +     so that module maintainers can now more easily write AppArmor profiles for NixOS.
> +     The most notable change on the user-side is the new option <xref linkend="opt-security.apparmor.policies"/>,
> +     replacing the previous <literal>profiles</literal> option
> +     to provide a way to disable a profile
> +     and to select whether to confine in enforce mode (default)
> +     or in complain mode (see <literal>journalctl -b --grep apparmor</literal>).
> +     Before enabling this module, either directly
> +     or by importing <literal>&lt;nixpkgs/nixos/modules/profiles/hardened.nix&gt;</literal>,

@8573, yes, the `hardened` profile is enabling `AppArmor`, hence people importing it would have their unconfined and newly confinable processes killed by default. Because `AppArmor` cannot confine them without killing them, enabling `killUnconfinedConfinables` by default is indeed privileging security over stability. I would argue that it respects the expectation of users importing a profile named: `hardened`. It would be more problematic if `AppArmor` were to be enabled by default on NixOS. So I guess the sensible thing is to disable `killUnconfinedConfinables` by default but enable it in the `hardened` profile, so that it can be enabled conciously by users privileging security, while privileging stability for all other users in case `AppArmor` becomes enabled by default one day.

Concerning data loss, `killUnconfinedConfinables` uses `kill(1)` to send a `SIGTERM`, not a `SIGKILL`, hence the processes have a chance to properly terminate without data loss or corruption, but not all are coded to graciously terminate like so. Ideally, they should also be restarted by `systemd`, but the service can be configured otherwise, and this is only for processes supervised by `systemd` or an other mecanism.

Concerning `system.autoUpgrade`, the introduction of a new (enabled by default) `AppArmor` profile in NixOS will indeed try to kill the processes matching that profile.

From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: add override for PostgreSQL database assertion
Date: Tue, 13 Jun 2023 10:47:42 +0000
Message-ID: <236062.rc1227925831@nixpkgs.nixlore.dev>
In-Reply-To: <236062.rc1227862131@nixpkgs.nixlore.dev>
References: <236062@nixpkgs.nixlore.dev> <236062.rc1227862131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236062#discussion_r1227925831
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -189,6 +191,18 @@ in {
>          '';
>        };
>  
> +      overrideLocalPostgresCheck = mkOption {

This is a good point, and something I didn't think of. However, I find it surprising / magic(TM) that this is at all dependent on the database URL as configured in the synapse configuration.

It seems that currently there is no strict dependency on PostgreSQL other than both being enabled, and the start order being encoded in the synapse unit's `After=` setting. In contrast to `Requires=`, the [`systemd.unit` manpage](https://www.freedesktop.org/software/systemd/man/systemd.unit.html#Before=) seems to suggest that this solely ensures ordering, but does not specify a hard requirement on the specified unit. This also holds in practice: specifying a non-existent service in `After=` is fine, whereas `Requires=` will generate a warning.

Keeping this in mind, it seems there's two options here:
- Right now, a local PostgreSQL database configured within Synapse will require PostgreSQL to be enabled, and started beforehand. We can generalize this behavior and say, if a PostgreSQL service is enabled through the corresponding `NixOS` module (generating a `postgres.service` unit), always start synapse after that (unconditionally add `After=postgres.service`). The one edge-case where the behavior would be different is when the system hosts a PostgreSQL database, but Synapse connects to a non-local instance instead.
- When a user chooses to override this check, it doesn't really make any sense to depend on an arbitrary `postgres.service`, either specified manually or generated through the corresponding unit file. Thus it also seems perfectly reasonable to remove this `After=` dependency when the override is used.

I also can't really come up with a better name. I'm leaning towards the latter option; could a compromise be that I add this as a remark in the option's documentation? Given that this is an edge-case, it seems fair to assume users would read that comment.

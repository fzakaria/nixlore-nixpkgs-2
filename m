From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: add override for PostgreSQL database assertion
Date: Tue, 13 Jun 2023 14:21:28 +0000
Message-ID: <236062.rc1228213647@nixpkgs.nixlore.dev>
In-Reply-To: <236062.rc1227862131@nixpkgs.nixlore.dev>
References: <236062@nixpkgs.nixlore.dev> <236062.rc1227862131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236062#discussion_r1228213647
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -189,6 +191,18 @@ in {
>          '';
>        };
>  
> +      overrideLocalPostgresCheck = mkOption {

> However, I find it surprising / magic(TM) that this is at all dependent on the database URL as configured in the synapse configuration

Yeah, noticed that too and wanted to fix it later on, but right now I have a different idea:

* drop the assertion because it was mainly supposed to be a helper to ease the migration. Currently, everyone who runs synapse should have postgres configured properly and everyone who's about to do so can see from the docs that configuring postgres manually is required, i.e. there's no real value to keep the assertion.
* add a `requires = ` that adds `postgresql.service` the same way `after` does. This will work fine for the majority of the cases.
* in your edge case you can fix the problem on your own entirely by doing `systemd.services.matrix-synapse.requires = lib.mkForce [];`.

And finally, we don't need to come up with an option name on our own then ;-)

wdyt?

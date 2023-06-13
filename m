From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: add override for PostgreSQL database assertion
Date: Tue, 13 Jun 2023 09:56:59 +0000
Message-ID: <236062.rc1227862131@nixpkgs.nixlore.dev>
In-Reply-To: <236062.patch.a6ba6ae00ef2@nixpkgs.nixlore.dev>
References: <236062@nixpkgs.nixlore.dev> <236062.patch.a6ba6ae00ef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236062#discussion_r1227862131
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

I think that the naming is slightly misleading since the condition using this option (`hasLocalPostgresDB`) also influences how unit ordering of `matrix-synapse.service` looks like (i.e. whether or not to depend on `postgresql.service`) and the option's name and description should reflect that.

Unfortunately I can't think of a better option name right now, sorry.

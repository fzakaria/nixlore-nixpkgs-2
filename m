From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: default createLocally to false
Date: Tue, 09 May 2023 18:55:37 +0000
Message-ID: <230888.rc1189017928@nixpkgs.nixlore.dev>
In-Reply-To: <230888.patch.f9f76529cd96@nixpkgs.nixlore.dev>
References: <230888@nixpkgs.nixlore.dev> <230888.patch.f9f76529cd96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230888#discussion_r1189017928
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.md b/nixos/modules/services/web-apps/nextcloud.md
> @@ -17,11 +17,11 @@ and optionally supports
> [...]
> -default, a local database will be created and nextcloud will connect to it via
> -socket; this can be disabled by setting
> +either `sqlite` (the default), `mysql`, or `pgsql`. For the last two a local
> +database may be created by setting
>  [`services.nextcloud.database.createLocally`](#opt-services.nextcloud.database.createLocally)
> -to `false`.
> +to `true`, this will also configure nextcloud connect to it through unix
> +socket.

Isn't an sqlite database created automatically by nextcloud anyways? The sentence "For the last two a local database may be created" is IMHO a bit misleading as it reads - for me at least - as you'd have to do some manual intervention for the sqlite case.

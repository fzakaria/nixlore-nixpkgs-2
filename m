From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: default createLocally to false
Date: Tue, 09 May 2023 18:54:53 +0000
Message-ID: <230888.rc1189017297@nixpkgs.nixlore.dev>
In-Reply-To: <230888.patch.f9f76529cd96@nixpkgs.nixlore.dev>
References: <230888@nixpkgs.nixlore.dev> <230888.patch.f9f76529cd96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230888#discussion_r1189017297
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -741,9 +741,8 @@ in {
>      { assertions = [
>        { assertion = cfg.database.createLocally -> cfg.config.dbpassFile == null;
>          message = ''
> -          Using `services.nextcloud.database.createLocally` (that now defaults
> -          to true) with database password authentication is no longer
> -          supported.
> +          Using `services.nextcloud.database.createLocally` with database
> +          password authentication is no longer supported.

Even though it's already mentioned in the docs, I'd probably add a note here that you're supposed to use socket auth now.

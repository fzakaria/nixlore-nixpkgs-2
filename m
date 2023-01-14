From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 5.7.18, nixos/firefly-iii: init
Date: Sat, 14 Jan 2023 16:06:25 +0000
Message-ID: <184362.rc1070315257@nixpkgs.nixlore.dev>
In-Reply-To: <184362.rc980204851@nixpkgs.nixlore.dev>
References: <184362@nixpkgs.nixlore.dev> <184362.rc980204851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184362#discussion_r1070315257
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
> @@ -0,0 +1,438 @@
> [...]
> +    assertions = [
> +      {
> +        assertion = db.createLocally -> db.user == user;
> +        message = "services.firefly-iii.database.user must be set to ${user} if services.firefly-iii.database.createLocally is set true.";
> +      }
> +      {
> +        assertion = db.createLocally -> db.passwordFile == null;
> +        message = "services.firefly-iii.database.passwordFile cannot be specified if services.bookstack.database.createLocally is set true.";

Good find!

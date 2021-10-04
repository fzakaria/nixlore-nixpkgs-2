From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.mautrix-facebook: init module
Date: Mon, 04 Oct 2021 21:33:48 +0000
Message-ID: <137438.rc721733174@nixpkgs.nixlore.dev>
In-Reply-To: <137438.patch.ed5403efc317@nixpkgs.nixlore.dev>
References: <137438@nixpkgs.nixlore.dev> <137438.patch.ed5403efc317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137438#discussion_r721733174
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-facebook.nix b/nixos/modules/services/misc/mautrix-facebook.nix
> @@ -0,0 +1,195 @@
> [...]
> +        ++ optional cfg.configurePostgresql "postgresql.service";
> +      after = wants;
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        Restart = "always";
> +
> +        User = "mautrix-facebook";

The service could rely on `DynamicUser` instead when using a remote database.

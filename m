From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.mautrix-facebook: init module
Date: Mon, 04 Oct 2021 22:02:45 +0000
Message-ID: <137438.rc721747890@nixpkgs.nixlore.dev>
In-Reply-To: <137438.rc721733174@nixpkgs.nixlore.dev>
References: <137438@nixpkgs.nixlore.dev> <137438.rc721733174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137438#discussion_r721747890
X-GitHub-Login: kevincox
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

For simplicity I think I'll leave this for now. I see this joins with your previous comment as well but I don't see much benefit at the moment. I think I'll wait for someone to come along who doesn't use configurePostgres to share their use case. Especially since one probably wants to pass secrets to this service and that is often done using filesystem permissions.

From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confinement: fix assert for serviceConfig.ProtectSystem
Date: Mon, 12 Oct 2020 07:49:58 +0000
Message-ID: <99000.rc503101474@nixpkgs.nixlore.dev>
In-Reply-To: <99000.rc502984688@nixpkgs.nixlore.dev>
References: <99000@nixpkgs.nixlore.dev> <99000.rc502984688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99000#discussion_r503101474
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/systemd-confinement.nix b/nixos/modules/security/systemd-confinement.nix
> @@ -160,7 +160,8 @@ in {
>                + " the 'users.users' option instead as this combination is"
>                + " currently not supported.";
>      }
> -    { assertion = !cfg.serviceConfig.ProtectSystem or false;
> +    { assertion = ! cfg.serviceConfig ? ProtectSystem ||
> +                  (lib.isBool cfg.serviceConfig.ProtectSystem && !cfg.serviceConfig.ProtectSystem);

Sure, I didn't know that syntax. I don't understand how it helps with type incompatibility (option is set as a string and compared to a bool), but it appears to works so accepted it.

For my culture, I read this as "if cfg.serviceConfig has ProtectSystem attribute then it also has to be equal to false", is that right? In that case why doesn't it fail with string comparison?

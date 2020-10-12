From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confinement: fix assert for serviceConfig.ProtectSystem
Date: Mon, 12 Oct 2020 23:37:39 +0000
Message-ID: <99000.rc503585988@nixpkgs.nixlore.dev>
In-Reply-To: <99000.rc502984688@nixpkgs.nixlore.dev>
References: <99000@nixpkgs.nixlore.dev> <99000.rc502984688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99000#discussion_r503585988
X-GitHub-Login: aszlig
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

> For my culture, I read this as "if cfg.serviceConfig has ProtectSystem attribute then it also has to be equal to false", is that right?

That's correct.

> In that case why doesn't it fail with string comparison?

The reason is that the `assignment` attribute is expected to be of type boolean, eg. if you do something like `if "foo" then ...` it will fail. However, since we're comparing two **different** types here, equality is *always* `false`, like eg. `"foo" == false`.

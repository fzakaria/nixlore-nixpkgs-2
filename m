From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confinement: fix assert for serviceConfig.ProtectSystem
Date: Mon, 12 Oct 2020 00:03:26 +0000
Message-ID: <99000.rc502984688@nixpkgs.nixlore.dev>
In-Reply-To: <99000.patch.a5f7dd23f7d0@nixpkgs.nixlore.dev>
References: <99000@nixpkgs.nixlore.dev> <99000.patch.a5f7dd23f7d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99000#discussion_r502984688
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

I know I'm being somewhat nitpicky, but I find this hard to read. What about this instead?

```suggestion
    { assertion = cfg.serviceConfig ? ProtectSystem -> cfg.serviceConfig.ProtectSystem == false;
```

Otherwise: :+1:

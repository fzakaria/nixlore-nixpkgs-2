From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] privatebin: init at 1.5.2; nixos/privatebin: init, nixosTests.privatebin: init, pbincli: init at 0.3.5
Date: Sun, 11 Feb 2024 05:15:30 +0000
Message-ID: <234287.rc1485467881@nixpkgs.nixlore.dev>
In-Reply-To: <234287.patch.39510fd3ef27@nixpkgs.nixlore.dev>
References: <234287@nixpkgs.nixlore.dev> <234287.patch.39510fd3ef27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234287#discussion_r1485467881
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/privatebin.nix b/nixos/modules/services/web-apps/privatebin.nix
> @@ -0,0 +1,278 @@
> [...]
> +  );
> +  finalCfg = recursiveUpdate cfg.settings db_config;
> +in
> +{
> +  meta.maintainers = with lib.maintainers; [ e1mo ];
> +
> +  options.services.privatebin = {
> +    enable = mkEnableOption (mdDoc "PrivateBin web application");

```suggestion
    enable = mkEnableOption "PrivateBin web application";
```
`lib.mdDoc` is now just an alias and can be safely removed everywhere.
see https://github.com/NixOS/nixpkgs/commit/d36f950d405369abca5144b14a201bc25c4a080a and https://github.com/NixOS/nixpkgs/pull/237557

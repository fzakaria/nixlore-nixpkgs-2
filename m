From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {guacamole-server,guacamole-client}: init at 1.5.2
Date: Thu, 15 Jun 2023 19:56:29 +0000
Message-ID: <237824.rc1231475215@nixpkgs.nixlore.dev>
In-Reply-To: <237824.r1482294926@nixpkgs.nixlore.dev>
References: <237824@nixpkgs.nixlore.dev> <237824.r1482294926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237824#discussion_r1231475215
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/guacamole.nix b/nixos/modules/services/web-apps/guacamole.nix
> @@ -0,0 +1,136 @@
> [...]
> +    services.guacamole = {
> +      enable = lib.mkEnableOption (lib.mdDoc "Apache Guacamole");
> +
> +      package = lib.mkPackageOptionMD pkgs "guacamole-server" { };
> +      clientPackage = lib.mkPackageOptionMD pkgs "guacamole-client" { };
> +
> +      extraEnvironment = lib.mkOption {
> +        type = lib.types.listOf lib.types.str;

```suggestion
        type = lib.types.attrsOf lib.types.str;
```
lists are impossible to override, and all valid env var names are valid as attrset keys.

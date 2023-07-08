From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Sat, 08 Jul 2023 12:53:01 +0000
Message-ID: <199705.rc1257261121@nixpkgs.nixlore.dev>
In-Reply-To: <199705.patch.dffdcfd44403@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev> <199705.patch.dffdcfd44403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#discussion_r1257261121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -318,13 +323,15 @@ let
>            shell = mkIf config.useDefaultShell (mkDefault cfg.defaultUserShell);
>          }
>          (mkIf config.isNormalUser {
> -          group = mkDefault "users";

```suggestion
          group = lib.mkIf (lib.versionOlder nixosConfig.system.stateVersion "23.11") (mkDefault "users");
```
or like this

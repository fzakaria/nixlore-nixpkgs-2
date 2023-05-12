From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/syncplay: add saltFile and extraArgs option
Date: Fri, 12 May 2023 14:06:54 +0000
Message-ID: <220096.rc1192427198@nixpkgs.nixlore.dev>
In-Reply-To: <220096.patch.fd671b1d1302@nixpkgs.nixlore.dev>
References: <220096@nixpkgs.nixlore.dev> <220096.patch.fd671b1d1302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220096#discussion_r1192427198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncplay.nix b/nixos/modules/services/networking/syncplay.nix
> @@ -74,21 +98,31 @@ in
> [...]
> +      after = [ "network-online.target" ];
>  
>        serviceConfig = {
>          User = cfg.user;
>          Group = cfg.group;
> -        LoadCredential = lib.mkIf (cfg.passwordFile != null) "password:${cfg.passwordFile}";
> +        LoadCredential = (lib.optional (cfg.passwordFile != null) "password:${cfg.passwordFile}")
> +          ++ (lib.optional (cfg.saltFile != null) "salt:${cfg.saltFile}");

```suggestion
        LoadCredential = lib.optional (cfg.passwordFile != null) "password:${cfg.passwordFile}"
          ++ lib.optional (cfg.saltFile != null) "salt:${cfg.saltFile}";
```

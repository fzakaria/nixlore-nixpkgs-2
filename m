From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/patroni: init
Date: Mon, 08 Aug 2022 14:37:26 +0000
Message-ID: <185039.rc940318769@nixpkgs.nixlore.dev>
In-Reply-To: <185039.patch.c13d9d0f2387@nixpkgs.nixlore.dev>
References: <185039@nixpkgs.nixlore.dev> <185039.patch.c13d9d0f2387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185039#discussion_r940318769
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/patroni/default.nix b/nixos/modules/services/cluster/patroni/default.nix
> @@ -0,0 +1,268 @@
> [...]
> +
> +  configFileName = "patroni-${cfg.scope}-${cfg.name}.yaml";
> +  configFile = format.generate configFileName cfg.settings;
> +in
> +{
> +  options.services.patroni = {
> +
> +    enable = mkEnableOption "Whether to enable Patroni";

```suggestion
    enable = mkEnableOption "Patroni";
```
that prefix is added by `mkEnableOption`

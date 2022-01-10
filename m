From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/teleport: init + tests
Date: Mon, 10 Jan 2022 07:27:45 +0000
Message-ID: <153825.rc780937374@nixpkgs.nixlore.dev>
In-Reply-To: <153825.patch.0806c2602a21@nixpkgs.nixlore.dev>
References: <153825@nixpkgs.nixlore.dev> <153825.patch.0806c2602a21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153825#discussion_r780937374
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
> @@ -0,0 +1,95 @@
> [...]
> +    ++ optional cfg.diag.enable "--diag-addr=${cfg.diag.addr}:${toString cfg.diag.port}"
> +    ++ optional (cfg.settings != { }) "--config=${settingsYaml.generate "teleport.yaml" cfg.settings}"
> +    ++ cfg.extraOpts;
> +in
> +{
> +  options = {
> +    services.teleport = with lib.types; {
> +      enable = mkEnableOption "Teleport service";

nit:
```suggestion
      enable = mkEnableOption "the Teleport service";
```

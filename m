From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ananicy: init at unstable-2021-11-05
Date: Wed, 10 Nov 2021 23:29:39 +0000
Message-ID: <144933.rc747065531@nixpkgs.nixlore.dev>
In-Reply-To: <144933.patch.8743e81cd309@nixpkgs.nixlore.dev>
References: <144933@nixpkgs.nixlore.dev> <144933.patch.8743e81cd309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144933#discussion_r747065531
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ananicy.nix b/nixos/modules/services/misc/ananicy.nix
> @@ -0,0 +1,107 @@
> [...]
> +  configFile = pkgs.writeText "ananicy.conf" (generators.toKeyValue { } cfg.settings);
> +  extraRules = pkgs.writeText "extraRules" cfg.extraRules;
> +  servicename = if ((lib.getName cfg.package) == (lib.getName pkgs.ananicy-cpp)) then "ananicy-cpp" else "ananicy";
> +in
> +{
> +  options = {
> +    services.ananicy = {
> +      enable = mkEnableOption "Ananicy, a auto nice daemon";

Small nitpick.

```suggestion
      enable = mkEnableOption "Ananicy, an auto nice daemon";
```

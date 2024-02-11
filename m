From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adaptivemm: init at unstable-20230116
Date: Sun, 11 Feb 2024 05:04:31 +0000
Message-ID: <225782.rc1485464593@nixpkgs.nixlore.dev>
In-Reply-To: <225782.patch.6c3d98dd0e1e@nixpkgs.nixlore.dev>
References: <225782@nixpkgs.nixlore.dev> <225782.patch.6c3d98dd0e1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225782#discussion_r1485464593
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/adaptivemm.nix b/nixos/modules/services/misc/adaptivemm.nix
> @@ -0,0 +1,86 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.adaptivemm;
> +in {
> +  options = {
> +    services.adaptivemm = {
> +      enable = mkEnableOption (lib.mdDoc "Proactively tune kernel free memory configuration");

```suggestion
      enable = mkEnableOption "Proactively tune kernel free memory configuration";
```
`lib.mdDoc` is now just an alias and can be safely removed everywhere.
see https://github.com/NixOS/nixpkgs/commit/d36f950d405369abca5144b14a201bc25c4a080a and https://github.com/NixOS/nixpkgs/pull/237557

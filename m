From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autosuspend: init at version 4.3.0
Date: Fri, 20 Jan 2023 14:36:53 +0000
Message-ID: <210666.rc1082624612@nixpkgs.nixlore.dev>
In-Reply-To: <210666.patch.693ec9880f2c@nixpkgs.nixlore.dev>
References: <210666@nixpkgs.nixlore.dev> <210666.patch.693ec9880f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210666#discussion_r1082624612
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autosuspend.nix b/nixos/modules/services/misc/autosuspend.nix
> @@ -0,0 +1,238 @@
> [...]
> +
> +  version = "4.3.0";
> +
> +  checkType = with types;
> +    submodule {
> +      freeformType = settingsFormat.type.nestedTypes.elemType;
> +
> +      options.enabled = mkEnableOption (mdDoc "this activity check");

wondering whether it would be better to default these to `true`:
```suggestion
      options.enabled = mkEnableOption (mdDoc "this activity check") // {
        default = true;
      };
```
if we shipped pre-defined checks/wake actions those should default to disabled, but if a user is explicitly writing down a check they probably don't expect it to be turned off by default? (similar to how systemd services are enabled by default as well)

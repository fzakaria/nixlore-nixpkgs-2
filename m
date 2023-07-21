From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{sway,river,hyprland}: improve common wayland-session module
Date: Fri, 21 Jul 2023 21:12:22 +0000
Message-ID: <240989.rc1271114689@nixpkgs.nixlore.dev>
In-Reply-To: <240989.patch.95674de399b4@nixpkgs.nixlore.dev>
References: <240989@nixpkgs.nixlore.dev> <240989.patch.95674de399b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240989#discussion_r1271114689
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
> @@ -120,39 +120,46 @@ in {
> [...]
> +    {
> +      assertions = [
> +        {
> +          assertion = cfg.extraSessionCommands != "" -> cfg.wrapperFeatures.base;
> +          message = ''
> +            The extraSessionCommands for Sway will not be run if
> +            wrapperFeatures.base is disabled.
> +          '';

```suggestion
          message = "The extraSessionCommands for Sway will not be run if wrapperFeatures.base is disabled.";
```

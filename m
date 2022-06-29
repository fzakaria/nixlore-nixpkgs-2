From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phylactery: init at 0.1.1
Date: Wed, 29 Jun 2022 14:00:53 +0000
Message-ID: <179425.rc909674290@nixpkgs.nixlore.dev>
In-Reply-To: <179425.patch.f5f338c8468a@nixpkgs.nixlore.dev>
References: <179425@nixpkgs.nixlore.dev> <179425.patch.f5f338c8468a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179425#discussion_r909674290
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/phylactery.nix b/nixos/modules/services/web-apps/phylactery.nix
> @@ -0,0 +1,51 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +let cfg = config.services.phylactery;
> +in {
> +  options.services.phylactery = {
> +    enable = mkEnableOption "Whether to enable Phylactery server.";

From `CONTRIBUTING.md`:
* `meta.description` should:
  * Be capitalized.
  * Not start with the package name.
  * **Not have a period at the end.**

And it's reasonable to extend this to NixOS modules too.
```suggestion
    enable = mkEnableOption "Whether to enable Phylactery server";
```
(And all the other options)

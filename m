From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galene: init at 0.2
Date: Fri, 22 Jan 2021 10:07:48 +0000
Message-ID: <109414.rc562523641@nixpkgs.nixlore.dev>
In-Reply-To: <109414.rc562333343@nixpkgs.nixlore.dev>
References: <109414@nixpkgs.nixlore.dev> <109414.rc562333343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109414#discussion_r562523641
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/galene.nix b/nixos/modules/services/web-apps/galene.nix
> @@ -0,0 +1,187 @@
> [...]
> +    services.galene = {
> +      enable = mkOption {
> +        default = false;
> +        type = types.bool;
> +        description = "Enable Galene Service.";
> +      };
> +
> +      stateDir = mkOption {

I feel it's good to let people decide where they want to put their state, and even if the other options exist, they default to reside in  ```${cfg.stateDir}``` which means you can change a single parameter (the stateDir) without having to change all of the other options.

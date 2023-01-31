From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Stash-bin: Init at 0.18.0
Date: Tue, 31 Jan 2023 00:31:55 +0000
Message-ID: <210307.rc1091304805@nixpkgs.nixlore.dev>
In-Reply-To: <210307.patch.b12ca265772f@nixpkgs.nixlore.dev>
References: <210307@nixpkgs.nixlore.dev> <210307.patch.b12ca265772f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210307#discussion_r1091304805
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/stash-bin.nix b/nixos/modules/services/misc/stash-bin.nix
> @@ -0,0 +1,117 @@
> [...]
> +  options.services.stash = {
> +    enable = mkEnableOption (mdDoc "Stash");
> +
> +    user = mkOption {
> +      type = types.str;
> +      default = "stash";
> +      description = mdDoc "User account under which Stash runs.";
> +    };

You're using `DynamicUser` now, so you can get rid of this.

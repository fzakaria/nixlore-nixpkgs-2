From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/soju: add module
Date: Sat, 05 Jun 2021 13:14:06 +0000
Message-ID: <125687.rc645989640@nixpkgs.nixlore.dev>
In-Reply-To: <125687.rc645913157@nixpkgs.nixlore.dev>
References: <125687@nixpkgs.nixlore.dev> <125687.rc645913157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125687#discussion_r645989640
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
> @@ -0,0 +1,126 @@
> [...]
> +      description = "Lines added verbatim to the configuration file.";
> +    };
> +  };
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +    users.users.soju = {

Ok, maybe I am a bit biased here because I'm not a big fan of systemd-ifying everything, but isn't this a rather non-standard approach? Adding a user to the `acme` group via `extraGroups` is simple, whereas I wouldn't expect the average NixOS user to know about SupplementaryGroups.

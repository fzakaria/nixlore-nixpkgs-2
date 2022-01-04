From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mbpfan: set aggressive default values
Date: Tue, 04 Jan 2022 23:00:46 +0000
Message-ID: <125376.rc778443661@nixpkgs.nixlore.dev>
In-Reply-To: <125376.rc749316831@nixpkgs.nixlore.dev>
References: <125376@nixpkgs.nixlore.dev> <125376.rc749316831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125376#discussion_r778443661
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mbpfan.nix b/nixos/modules/services/misc/mbpfan.nix
> @@ -29,23 +29,23 @@ in {
> [...]
>          The maximum fan speed.
>        '';
>      };
>  
>      lowTemp = mkOption {
>        type = types.int;
> -      default = 63;
> +      default = 55;

Re-reading this. Maybe upstream hasn't provided sensible defaults for aarch64-darwin yet? That'd be sufficient reason to deviate from the defaults, imo. Would require testing on a variety of cpus ideally. And maybe it should only deviate if the platform is aarch64-darwin?

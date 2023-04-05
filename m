From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/esphome: init module
Date: Wed, 05 Apr 2023 15:02:50 +0000
Message-ID: <222617.rc1158649336@nixpkgs.nixlore.dev>
In-Reply-To: <222617.rc1158413860@nixpkgs.nixlore.dev>
References: <222617@nixpkgs.nixlore.dev> <222617.rc1158413860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222617#discussion_r1158649336
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/esphome.nix b/nixos/modules/services/home-automation/esphome.nix
> @@ -0,0 +1,153 @@
> [...]
> +          modifier = mkOption {
> +            example = "rw";
> +            type = types.str;
> +            description = lib.mdDoc ''
> +              Device node access modifier. Takes a combination
> +              `r` (read), `w` (write), and `m` (mknod). See the
> +              `systemd.resource-control(5)` man page for more
> +              information.

I originally just adopted this from the nix-containers definition, since they also needed this. But you are right, in this case it always makes sense to use rw. Will change.

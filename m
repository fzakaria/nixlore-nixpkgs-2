From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 23 Feb 2023 19:11:29 +0000
Message-ID: <216245.rc1116137531@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc1116118196@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc1116118196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1116137531
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/linux-enable-ir-emitter.nix b/nixos/modules/services/misc/linux-enable-ir-emitter.nix
> @@ -0,0 +1,47 @@
> [...]
> +        description = mdDoc ''
> +          Package to use for the Linux Enable IR Emitter service.
> +        '';
> +      };
> +
> +      device = mkOption {
> +        type = types.lines;
> +        default = "video2";

Yes, I should make the option more explicit. I'll make it take `types.str` and have a default value of `/dev/video2`. It's supposed to be the IR camera that will be used for driver configuring the blinking mode.

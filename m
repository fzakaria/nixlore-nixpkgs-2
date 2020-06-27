From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/undervolt: misc cleanups / fixes
Date: Sat, 27 Jun 2020 11:52:24 +0000
Message-ID: <90144.rc446517062@nixpkgs.nixlore.dev>
In-Reply-To: <90144.patch.afae933693b8@nixpkgs.nixlore.dev>
References: <90144@nixpkgs.nixlore.dev> <90144.patch.afae933693b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90144#discussion_r446517062
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/undervolt.nix b/nixos/modules/services/hardware/undervolt.nix
> @@ -1,18 +1,32 @@
> [...]
> -      type = types.bool;
> -      default = false;
> -      description = ''
> -        Whether to undervolt intel cpus.
> -      '';
> -    };
> +    enable = mkEnableOption
> +      "Intel CPU undervolting service (WARNING: may permanently damage your hardware!)";

This makes it sound like it's an official undervolting service by Intel, we should probably clarify that.

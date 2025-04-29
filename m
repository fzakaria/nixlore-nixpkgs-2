From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add U-Boot firmware environment tool package and tool configuration module
Date: Tue, 29 Apr 2025 09:01:09 +0000
Message-ID: <245511.rc2065838997@nixpkgs.nixlore.dev>
In-Reply-To: <245511.rc1275601612@nixpkgs.nixlore.dev>
References: <245511@nixpkgs.nixlore.dev> <245511.rc1275601612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245511#discussion_r2065838997
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fwenv.nix b/nixos/modules/hardware/fwenv.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +
> +    environment.etc."fw_env.config".text = ''
> +      ${cfg.device} 0x${lib.toHexString cfg.offset} 0x${lib.toHexString cfg.size}${
> +        lib.optionalString (cfg.secsize != null) " 0x${lib.toHexString cfg.secsize}${
> +          lib.optionalString (cfg.numsec != null) " ${cfg.numsec}"
> +        }"

I think that having it as a string in the end is just a better choice. It is just easier for the embedded users to specify it in hex, as that is the format commonly used to specify hardware addresses, and unless Nix starts supporting hex numbers, it makes no sense to let users enter real numbers.

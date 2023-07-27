From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add U-Boot firmware environment tool package and tool configuration module
Date: Thu, 27 Jul 2023 00:19:47 +0000
Message-ID: <245511.rc1275601612@nixpkgs.nixlore.dev>
In-Reply-To: <245511.r1548799339@nixpkgs.nixlore.dev>
References: <245511@nixpkgs.nixlore.dev> <245511.r1548799339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245511#discussion_r1275601612
X-GitHub-Login: samueldr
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

These will need a helper to produce the right numbers I suppose...

Also to check: does the U-Boot tool accept decimal values instead? That would make the job easier by *just* using `toString cfg.whatever`, and relying on int `toString`ing to decimal, and `toString` on strings just being a tad redundant.

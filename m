From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve zs-apc-spdu-ctl
Date: Fri, 12 Mar 2021 01:42:46 +0000
Message-ID: <116015.rc592852160@nixpkgs.nixlore.dev>
In-Reply-To: <116015@nixpkgs.nixlore.dev>
References: <116015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116015#discussion_r592852160
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zs-apc-spdu-ctl.nix b/nixos/modules/programs/zs-apc-spdu-ctl.nix
> @@ -0,0 +1,71 @@
> [...]
> +      description = "Set the hostname or IP address of host";
> +    };
> +
> +    apc = mkOption {
> +      type = types.str;
> +      default = "";
> +      description = "Set the APC for this host";
> +    };

This field should be required if `cfg.defaultApc` is not set (`= ""`).

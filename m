From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slskd: init module
Date: Mon, 13 Nov 2023 09:58:49 +0000
Message-ID: <233648.rc1390876437@nixpkgs.nixlore.dev>
In-Reply-To: <233648.rc1390583791@nixpkgs.nixlore.dev>
References: <233648@nixpkgs.nixlore.dev> <233648.rc1390583791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233648#discussion_r1390876437
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
> @@ -0,0 +1,211 @@
> [...]
> +        isSystemUser = true;
> +        group = "slskd";
> +      };
> +      groups.slskd = {};
> +    };
> +
> +    # Reverse proxy configuration
> +    services.nginx.enable = true;

Oh yeah, that's problematic indeed, didn't think of it. I'll look for a fix, thanks for linking.

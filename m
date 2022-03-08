From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: add nbd service and test
Date: Tue, 08 Mar 2022 20:28:17 +0000
Message-ID: <163009.rc822043892@nixpkgs.nixlore.dev>
In-Reply-To: <163009.patch.252f20aaa274@nixpkgs.nixlore.dev>
References: <163009@nixpkgs.nixlore.dev> <163009.patch.252f20aaa274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163009#discussion_r822043892
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nbd.nix b/nixos/modules/services/networking/nbd.nix
> @@ -0,0 +1,152 @@
> [...]
> +          description = "Port to listen on. The port is NOT automatically opened in the firewall.";
> +        };
> +
> +        extraOptions = mkOption {
> +          type = iniFields;
> +          default = {
> +            allowlist = false;
> +          };

these defaults will be completely ignored if a user sets `extraOptions` (same in exports). if that's not what you want you'll have to explicitly set them in the `config` section with `mkDefault` applied to the values.

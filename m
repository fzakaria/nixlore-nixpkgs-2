From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin-builder: use port 31022 by default
Date: Fri, 09 Jun 2023 07:15:35 +0000
Message-ID: <236389.rc1223933794@nixpkgs.nixlore.dev>
In-Reply-To: <236389.patch.98d970bc375c@nixpkgs.nixlore.dev>
References: <236389@nixpkgs.nixlore.dev> <236389.patch.98d970bc375c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236389#discussion_r1223933794
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -868,6 +880,17 @@ in
> [...]
> +        type = types.bool;
> +        default = false;
> +        description =
> +          lib.mdDoc ''
> +            If enabled, always use `NIX_SSL_CERT_FILE` from the host
> +            to pass CA certificates to the VM.
> +          '';
> +      };

Could we accept an optional path to a certificate file instead? This way `qemu-vm` need not implicitly depend upon NIX_SSL_CERT_FILE.

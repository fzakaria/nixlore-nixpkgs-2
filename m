From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin-builder: use port 31022 by default
Date: Mon, 12 Jun 2023 14:36:39 +0000
Message-ID: <236389.rc1226779647@nixpkgs.nixlore.dev>
In-Reply-To: <236389.rc1223938689@nixpkgs.nixlore.dev>
References: <236389@nixpkgs.nixlore.dev> <236389.rc1223938689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236389#discussion_r1226779647
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -1003,8 +1026,14 @@ in
> [...]
>        };
> +      certs = mkIf cfg.useHostCerts {
> +        source = ''"$TMPDIR"/certs'';
> +        target = "/etc/ssl/certs";
> +      };
>      };
>  
> +    security.pki.enable = mkIf cfg.useHostCerts false;

Besides mounted files, this module could support mutable ca files, which is similar but does not require virtualization or any kind of mount.
In both cases, the added value of this module is the knowledge of which files should be symlinked to the certificate file; whether that's a file that's composed from n immutable sources, or a single mutable or mounted file.

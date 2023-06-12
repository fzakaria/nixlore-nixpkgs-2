From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin-builder: use port 31022 by default
Date: Mon, 12 Jun 2023 14:32:09 +0000
Message-ID: <236389.rc1226773638@nixpkgs.nixlore.dev>
In-Reply-To: <236389.rc1223938689@nixpkgs.nixlore.dev>
References: <236389@nixpkgs.nixlore.dev> <236389.rc1223938689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236389#discussion_r1226773638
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

I don't think PKI is something you can disable. The packages you install will rely on it anyway. They generally can't even be configured to work without it, so the idea that `security.pki.enable = false;` would disable this crucial security feature is not realistic, and not something anyone would want in real life systems. Probably not even in tests.

How about `security.pki.etc.enableCACert` or something like that?

I think it would also make more sense for the `ca.nix` module to be responsible for handling this use case. That way it can't be accidentally forgotten about when `ca.nix` is inevitably changed in a way that's not compatible with mounted files.

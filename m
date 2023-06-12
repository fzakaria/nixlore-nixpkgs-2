From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin-builder: use port 31022 by default
Date: Mon, 12 Jun 2023 13:36:35 +0000
Message-ID: <236389.rc1226679935@nixpkgs.nixlore.dev>
In-Reply-To: <236389.rc1223938689@nixpkgs.nixlore.dev>
References: <236389@nixpkgs.nixlore.dev> <236389.rc1223938689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236389#discussion_r1226679935
X-GitHub-Login: Gabriella439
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

Instead of automatically disabling `security.pki` I think it should be treated as an error if the two options conflict.  In other words, something like:

```nix
{ assertions = [
    { assertion = !(config.services.pki.enable && config.virtualisation.useHostCerts);
      message = "…";
    }
  ];
}
```

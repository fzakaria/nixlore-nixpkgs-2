From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Thu, 13 Jul 2023 21:25:34 +0000
Message-ID: <243169.rc1263067859@nixpkgs.nixlore.dev>
In-Reply-To: <243169.patch.a4a9be35f4a8@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.patch.a4a9be35f4a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1263067859
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nfs/kerberos.nix b/nixos/tests/nfs/kerberos.nix
> @@ -3,12 +3,14 @@ import ../make-test-python.nix ({ pkgs, lib, ... }:
> [...]
> +        domain_realm."nfs.test"   = "NFS.TEST";
> +        libdefaults.default_realm = "NFS.TEST";
> +        realms."NFS.TEST" =
> +          { admin_server = "server.nfs.test";
> +            kdc = "server.nfs.test";
> +          };
> +      };
>      };

```suggestion
  krb5 = {
    enable = true;
    settings = {
      domain_realm."nfs.test" = "NFS.TEST";
      libdefaults.default_realm = "NFS.TEST";
      realms."NFS.TEST" = {
        admin_server = "server.nfs.test";
        kdc = "server.nfs.test";
      };
    };
  };
```

From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add a simple builder for merging self-contained NixOS modules
Date: Thu, 11 Nov 2021 16:29:29 +0000
Message-ID: <145507.rc747646254@nixpkgs.nixlore.dev>
In-Reply-To: <145507.patch.dab9defd7df8@nixpkgs.nixlore.dev>
References: <145507@nixpkgs.nixlore.dev> <145507.patch.dab9defd7df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145507#discussion_r747646254
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/merge-nixos-modules/tests.nix b/pkgs/build-support/merge-nixos-modules/tests.nix
> @@ -0,0 +1,51 @@
> [...]
> +    name = "merge-one.nix";
> +    moduleFiles = [ configA ];
> +  };
> +
> +  many = pkgs.mergeNixOSModules {
> +    name = "merge-many.nix";
> +    moduleFiles = [ configA configB configC configC configC ];
> +  };

```
$ nix-build ./pkgs/build-support/merge-nixos-modules/tests.nix -A many 
this derivation will be built:
  /nix/store/ymqy74h7iqbr2slbfw4znkc093xmcwns-merge-many.nix.drv
building '/nix/store/ymqy74h7iqbr2slbfw4znkc093xmcwns-merge-many.nix.drv'...
Validating the input configuration files before merging...
Validating file /nix/store/zn88z189lyvgz0hvw03503f41j7vgqha-configA.nix...
....Ok.
Validating file /nix/store/qc9yp63qy6i7m8ilx6n915c9ddrmrwav-configB.nix...
....Ok.
Validating file /nix/store/9b4ng9x3vr7q1x8578v5hgw7axm8m8ls-configC.nix...
....Ok.
Validating file /nix/store/9b4ng9x3vr7q1x8578v5hgw7axm8m8ls-configC.nix...
....Ok.
Validating file /nix/store/9b4ng9x3vr7q1x8578v5hgw7axm8m8ls-configC.nix...
....Ok.
Formatting the merged configuration file...
/nix/store/n97rrp7k8wq8mzc7sw2mrgsxdq6v6fxh-merge-many.nix
1 / 1 have been reformatted
Validating file /nix/store/n97rrp7k8wq8mzc7sw2mrgsxdq6v6fxh-merge-many.nix...
....Ok.
/nix/store/n97rrp7k8wq8mzc7sw2mrgsxdq6v6fxh-merge-many.nix
```

```nix
{
  imports = [
    {
      _file = "merge-many.nix:merged-from:/nix/store/lyp59y0s8p1mikslz9zninxbjb6jn83a-configA.nix";
      imports = [
        ({ config, pkgs, ... }: {
          services.configA.enable = true;
          networking.hostName = "example";
          environment.systemPackages = with pkgs; [ hello ];
        })
      ];
    }
    {
      _file = "merge-many.nix:merged-from:/nix/store/qc9yp63qy6i7m8ilx6n915c9ddrmrwav-configB.nix";
      imports = [
        ({ config, pkgs, ... }: {
          services.configB.enable = true;
        })
      ];
    }
    {
      _file = "merge-many.nix:merged-from:/nix/store/9b4ng9x3vr7q1x8578v5hgw7axm8m8ls-configC.nix";
      imports = [
        ({ config, pkgs, ... }: {
          services.configC.enable = true;
        })
      ];
    }
    {
      _file = "merge-many.nix:merged-from:/nix/store/9b4ng9x3vr7q1x8578v5hgw7axm8m8ls-configC.nix";
      imports = [
        ({ config, pkgs, ... }: {
          services.configC.enable = true;
        })
      ];
    }
    {
      _file = "merge-many.nix:merged-from:/nix/store/9b4ng9x3vr7q1x8578v5hgw7axm8m8ls-configC.nix";
      imports = [
        ({ config, pkgs, ... }: {
          services.configC.enable = true;
        })
      ];
    }
  ];
}
```

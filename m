From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add a simple builder for merging self-contained NixOS modules
Date: Thu, 11 Nov 2021 16:28:55 +0000
Message-ID: <145507.rc747645813@nixpkgs.nixlore.dev>
In-Reply-To: <145507.patch.dab9defd7df8@nixpkgs.nixlore.dev>
References: <145507@nixpkgs.nixlore.dev> <145507.patch.dab9defd7df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145507#discussion_r747645813
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/merge-nixos-modules/tests.nix b/pkgs/build-support/merge-nixos-modules/tests.nix
> @@ -0,0 +1,51 @@
> [...]
> +    name = "merge-none.nix";
> +    moduleFiles = [ ];
> +  };
> +
> +  one = pkgs.mergeNixOSModules {
> +    name = "merge-one.nix";
> +    moduleFiles = [ configA ];
> +  };

```
$ nix-build ./pkgs/build-support/merge-nixos-modules/tests.nix -A one  
this derivation will be built:
  /nix/store/k0h9hxmivjminhvp52qk4wa226cq4801-merge-one.nix.drv
building '/nix/store/k0h9hxmivjminhvp52qk4wa226cq4801-merge-one.nix.drv'...
Validating the input configuration files before merging...
Validating file /nix/store/zn88z189lyvgz0hvw03503f41j7vgqha-configA.nix...
....Ok.
Formatting the merged configuration file...
/nix/store/njzmbs1sw910b2dqf3kfdik3vr8fv15x-merge-one.nix
1 / 1 have been reformatted
Validating file /nix/store/njzmbs1sw910b2dqf3kfdik3vr8fv15x-merge-one.nix...
....Ok.
/nix/store/njzmbs1sw910b2dqf3kfdik3vr8fv15x-merge-one.nix
```

```nix
{
  imports = [
    {
      _file = "merge-one.nix:merged-from:/nix/store/lyp59y0s8p1mikslz9zninxbjb6jn83a-configA.nix";
      imports = [
        ({ config, pkgs, ... }: {
          services.configA.enable = true;
          networking.hostName = "example";
          environment.systemPackages = with pkgs; [ hello ];
        })
      ];
    }
  ];
}
```

From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add a simple builder for merging self-contained NixOS modules
Date: Thu, 11 Nov 2021 16:30:21 +0000
Message-ID: <145507.rc747646884@nixpkgs.nixlore.dev>
In-Reply-To: <145507.patch.dab9defd7df8@nixpkgs.nixlore.dev>
References: <145507@nixpkgs.nixlore.dev> <145507.patch.dab9defd7df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145507#discussion_r747646884
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/merge-nixos-modules/tests.nix b/pkgs/build-support/merge-nixos-modules/tests.nix
> @@ -0,0 +1,51 @@
> [...]
> +    name = "merge-many.nix";
> +    moduleFiles = [ configA configB configC configC configC ];
> +  };
> +
> +  broken = pkgs.mergeNixOSModules {
> +    name = "merge-broken.nix";
> +    moduleFiles = [ configA configB configC configBroken ];
> +  };

```
$ nix-build ./pkgs/build-support/merge-nixos-modules/tests.nix -A broken 
this derivation will be built:
  /nix/store/7kwpb20r76gb1v09pp7nxj61cbqrg7j4-merge-broken.nix.drv
building '/nix/store/7kwpb20r76gb1v09pp7nxj61cbqrg7j4-merge-broken.nix.drv'...
Validating the input configuration files before merging...
Validating file /nix/store/zn88z189lyvgz0hvw03503f41j7vgqha-configA.nix...
....Ok.
Validating file /nix/store/qc9yp63qy6i7m8ilx6n915c9ddrmrwav-configB.nix...
....Ok.
Validating file /nix/store/9b4ng9x3vr7q1x8578v5hgw7axm8m8ls-configC.nix...
....Ok.
Validating file /nix/store/qs4dxxy842nalcws51pm6wrm91i0aqbn-configBroken.nix...
error: syntax error, unexpected '}', at /nix/store/qs4dxxy842nalcws51pm6wrm91i0aqbn-configBroken.nix:3:1
     1  { config, pkgs, ... }: {
     2    services.configBroken.enable =
     3  }
Input modules failed validation, cannot merge.
```

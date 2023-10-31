From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazecor: init at 1.3.6
Date: Tue, 31 Oct 2023 08:07:47 +0000
Message-ID: <254264.rc1377192783@nixpkgs.nixlore.dev>
In-Reply-To: <254264.rc1376416692@nixpkgs.nixlore.dev>
References: <254264@nixpkgs.nixlore.dev> <254264.rc1376416692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254264#discussion_r1377192783
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bazecor/default.nix b/pkgs/applications/misc/bazecor/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  ];
> +
> +  # Also expose the udev rules here, so it can be used as:
> +  #   services.udev.packages = [ pkgs.bazecor ];
> +  # to allow non-root modifications to the keyboards.
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/bazecor-* $out/bin/bazecor

It fails at runtime, but now I double-checked and *it seems to be a flake-only issue*. Here's how I run it:

```
$ nix run .#bazecor
error: unable to execute '/nix/store/z4n94dzsb5l9w2skg1b1x47d87lif1zn-bazecor-1.3.6/bin/bazecor-1.3.6': No such file or directory
```

Here's how I have it declared on [my flake](https://github.com/gvolpe/nix-config/blob/master/flake.nix#L96): 

```nix
{
  packages.${system} = {
    inherit (pkgs) bazecor metals metals-updater;
  };
}
```

Adding an `apps` entry as follows fixes the issue. I guess it's because the name of the derivation includes the version.

```nix
{
  apps.${system}.bazecor = {
    type = "app";
    program = "${pkgs.bazecor}/bin/bazecor";
  };
}
```

Apologies for boycotting your PR, this is the last one I promise 😄

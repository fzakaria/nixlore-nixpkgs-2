From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules/installer/kexec/kexec-boot.nix: move into nixos/lib, expose `kexec` nixos/release.nix
Date: Thu, 09 Jun 2022 10:49:28 +0000
Message-ID: <177010.rc893355582@nixpkgs.nixlore.dev>
In-Reply-To: <177010.patch.06aa64684c67@nixpkgs.nixlore.dev>
References: <177010@nixpkgs.nixlore.dev> <177010.patch.06aa64684c67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177010#discussion_r893355582
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-kexec.section.md b/nixos/doc/manual/installation/installing-kexec.section.md
> @@ -0,0 +1,59 @@
> [...]
> +
> +{
> +  myNetboot = makeKexec {
> +    module = ./path/to/my/config.nix;
> +    inherit system;
> +  };
> +}
> +```

+1 for adding to `release.nix`, so we have ready-built default images, but why not keep the module?

`makeKexec` is a let binding, which is only accessible by Nixpkgs forks.

You could use the module in `release.nix`. That will keep `release.nix` simple and serve as a reasonable example of how to build one in an expression, for people who prefer to dive into code and learn by example.

I guess the alternative is to expose `makeKexec`, but that would create yet another entrypoint into NixOS, which is hostile to composition.

This seems to be a working example with the module:
```nix
let
  kexecConfig = import <nixpkgs/nixos> {
    configuration = { modulesPath, ... }: {
      imports = [
        (modulesPath + "/installer/kexec/kexec-boot.nix")
        (modulesPath + "/installer/netboot/netboot-minimal.nix")
        # for example
        ./configuration.nix
      ];
    };
  };
in
kexecConfig.config.system.build.kexecBoot
```
or perhaps a command-line alternative

`configuration.nix`
```
{ modulesPath, ... }: {
  imports = [
    (modulesPath + "/installer/kexec/kexec-boot.nix")
    (modulesPath + "/installer/netboot/netboot-minimal.nix")
  ];
};
```
```
nix-build '<nixpkgs/nixos>' \
  --arg configuration ./configuration.nix \
  --attr config.system.build.kexecBoot
```

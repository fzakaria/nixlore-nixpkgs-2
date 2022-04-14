From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/installer: add kexec-boot
Date: Thu, 14 Apr 2022 14:57:08 +0000
Message-ID: <161253.rc850531878@nixpkgs.nixlore.dev>
In-Reply-To: <161253.patch.8ea2f75b72e1@nixpkgs.nixlore.dev>
References: <161253@nixpkgs.nixlore.dev> <161253.patch.8ea2f75b72e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161253#discussion_r850531878
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/kexec/kexec-boot.nix b/nixos/modules/installer/kexec/kexec-boot.nix
> @@ -0,0 +1,51 @@
> [...]
> +  imports = [
> +    (modulesPath + "/installer/netboot/netboot-minimal.nix")
> +  ];
> +
> +  config = {
> +    system.build.kexecBoot =
> +      let
> +        kexecScript = pkgs.writeScript "kexec-boot" ''

Maybe add:

```nix
# this script intentionally uses system dependencies for efficiency,
# instead of e.g. ${bash}.
```

Would be cool to have a script that rolls everything up into a tarball or into a self-unpacking script, so this can deployed by copying one file or an `ssh foo 'curl | sh'` one-liner.
Portability would also be a reason not to hardcode those deps.

From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/installer: add kexec-boot
Date: Thu, 14 Apr 2022 15:38:34 +0000
Message-ID: <161253.rc850570513@nixpkgs.nixlore.dev>
In-Reply-To: <161253.rc850531878@nixpkgs.nixlore.dev>
References: <161253@nixpkgs.nixlore.dev> <161253.rc850531878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161253#discussion_r850570513
X-GitHub-Login: lassulus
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

maybe we can take some inspiration here: https://github.com/nix-community/nixos-generators/blob/master/formats/kexec.nix#L23

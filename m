From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] boot.loader.systemd-boot: add extraInstallCommands option
Date: Mon, 14 Nov 2022 12:03:10 +0000
Message-ID: <200715.rc1021431481@nixpkgs.nixlore.dev>
In-Reply-To: <200715.patch.99a1b82d6123@nixpkgs.nixlore.dev>
References: <200715@nixpkgs.nixlore.dev> <200715.patch.99a1b82d6123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200715#discussion_r1021431481
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -57,6 +57,11 @@ let
>        --disallow-untyped-defs \
>        $out
>    '';
> +
> +  finalSystemdBootBuilder = pkgs.writeScript "install-systemd-boot.sh" (''
> +    #!${pkgs.runtimeShell}
> +    ${checkedSystemdBootBuilder} $@
> +  '' + cfg.extraInstallCommands);

```suggestion
  finalSystemdBootBuilder = pkgs.writeScript "install-systemd-boot.sh" ''
    #!${pkgs.runtimeShell}
    ${checkedSystemdBootBuilder} $@
    ${cfg.extraInstallCommands}
  '';
```

From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.kexec: better test if we are in a new system
Date: Sat, 16 Apr 2022 17:22:58 +0000
Message-ID: <168945.rc851652143@nixpkgs.nixlore.dev>
In-Reply-To: <168945.rc851651879@nixpkgs.nixlore.dev>
References: <168945@nixpkgs.nixlore.dev> <168945.rc851651879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168945#discussion_r851652143
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kexec.nix b/nixos/tests/kexec.nix
> @@ -18,28 +16,32 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
>  
>      node2 = { modulesPath, ... }: {
>        virtualisation.vlans = [ ];
> +      environment.systemPackages = [ pkgs.hello ];
>        imports = [
>          "${modulesPath}/installer/kexec/kexec-boot.nix"
> +        "${modulesPath}/profiles/minimal.nix

yes, building the squashfs takes forever, so I wanted to minimize that a bit while testing and figured other people wanted the same

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Sun, 20 Nov 2022 22:33:14 +0000
Message-ID: <166858.rc1027365116@nixpkgs.nixlore.dev>
In-Reply-To: <166858.patch.29e435f09885@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev> <166858.patch.29e435f09885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#discussion_r1027365116
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/default.nix b/pkgs/tools/admin/lxd/default.nix
> @@ -70,41 +83,42 @@ buildGoModule rec {
> [...]
>    '';
>  
> -  passthru.tests.lxd = nixosTests.lxd;
> -  passthru.tests.lxd-nftables = nixosTests.lxd-nftables;
> +  passthru.tests = {
> +    lxd = nixosTests.lxd;
> +    lxd-nftables = nixosTests.lxd-nftables;
> +    lxd-qemu = nixosTests.lxd-qemu;

```suggestion
    inherit (nixosTests) lxd lxd-nftables lxd-qemu;
```

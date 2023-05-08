From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Mon, 08 May 2023 18:55:54 +0000
Message-ID: <215158.rc1187783534@nixpkgs.nixlore.dev>
In-Reply-To: <215158.patch.a36d1107a89d@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev> <215158.patch.a36d1107a89d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158#discussion_r1187783534
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15867,6 +15867,8 @@ with pkgs;
>  
>    ograc = callPackage ../development/tools/rust/ograc { };
>  
> +  opensmalltalk-vm = callPackage ../development/compilers/opensmalltalk-vm { };

This isn't good because `nix build -f nixpkgs opensmalltalk-vm` builds something with a binary called `squeak` that doesn't run squeak. I think the VMs could be moved into the top-level packages or otherwise replace the current `squeak` package.

```
  inherit (callPackages ../development/compilers/opensmalltalk-vm { })
    newspeak-cog-spur squeak-cog-spur;
```

From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptodev: remove
Date: Wed, 08 Feb 2023 08:22:10 +0000
Message-ID: <215193.c1422208900@nixpkgs.nixlore.dev>
In-Reply-To: <215193@nixpkgs.nixlore.dev>
References: <215193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215193#issuecomment-1422208900
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are active users of cryptodev out there, like in https://github.com/NixOS/nixpkgs/issues/211695
And it builds fine with later versions of kernels:
```diff
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26050,7 +26050,7 @@ with pkgs;

   linux-doc = callPackage ../os-specific/linux/kernel/htmldocs.nix { };

-  cryptodev = linuxKernel.packages.linux_4_9.cryptodev;
+  cryptodev = linuxKernel.packages.linux_6_1.cryptodev;

   dpdk = callPackage ../os-specific/linux/dpdk {
     kernel = null; # dpdk modules are in linuxPackages.dpdk.kmod
```

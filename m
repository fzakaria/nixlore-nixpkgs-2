From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages_5_4_hardened.kernel: fix broken KConfig
Date: Wed, 31 May 2023 15:16:20 +0000
Message-ID: <235027.c1570432726@nixpkgs.nixlore.dev>
In-Reply-To: <235027@nixpkgs.nixlore.dev>
References: <235027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235027#issuecomment-1570432726
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed that the `linuxKernel.packages.{version}_hardened` attrsets were defined as `packagesFor (hardenedKernelFor linuxKernel.kernels.{version} {overrides})`. So I redefined it to derive from the `kernels` attrset as the source of truth.

In addition the `hardenedPackagesFor` function is misleading since the overrides only affect `kernel`, not any of the other modules that are include in the package-set so it should be considered for removal.

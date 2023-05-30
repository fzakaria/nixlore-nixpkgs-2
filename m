From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.kernels.linux_5_4_hardened
Date: Tue, 30 May 2023 15:42:28 +0000
Message-ID: <233268.c1568664478@nixpkgs.nixlore.dev>
In-Reply-To: <233268@nixpkgs.nixlore.dev>
References: <233268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233268#issuecomment-1568664478
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`linuxKernel.packages.linux_5_4_hardened.kernel.stdenv.cc`:
> «derivation /nix/store/ch69410hjaid50ahciri4qq5fxwb5dmp-gcc-wrapper-10.4.0.drv»

`linuxKernel.kernels.linux_5_4_hardened.stdenv.cc`
> «derivation /nix/store/c3hq1kg9ylf72b2rp0n6xj13nl8zd8xf-gcc-wrapper-12.2.0.drv»

It looks like there is another definition here which doesn't override the stdenv:
https://github.com/NixOS/nixpkgs/blob/859e3f35c8877a5c55585ca15c6956b4fc255102/pkgs/top-level/linux-kernels.nix#L266

But since the failures are happening in the kernel package-set, I don't believe the kernel with the missing stdenv is related.

From: "jhvst" <jhvst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] opengl: use requiredKernelConfig
Date: Mon, 29 Aug 2022 10:28:29 +0000
Message-ID: <187588.c1230098455@nixpkgs.nixlore.dev>
In-Reply-To: <187588@nixpkgs.nixlore.dev>
References: <187588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187588#issuecomment-1230098455
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the testing @rnhmjoj. You hit some deficiencies I found when building a minimal custom kernel. Long story short, it's easy to miss required features as few packages know their kernel requirements, and while there exists a range of options how to apply kernel configuration options, the ordering when such changes are applied and become visible is confusing. At the current state of affairs, builds which use a custom kernel could be accidentally broken (with your patch example being, I think, a perfectly reasonable source of configuration conflict, and which may quite a lot e.g. on nixos-mobile configurations).

Few comments on your points, given my short experience with kernel configuration:

1. The `features` option seems confusing, because it seems to introduce extra configuration into the kernel which is not derivable from the applied NixOS packages. That is, I think in a perfect world each of the NixOS packages know what kernel options are required, and these requirements cascade into feature sets automatically, thus avoiding the need for the `features` to exist. Further, given the existence of `kernelPatches`, there seems to be a way to apply arbitrary kernel configuration for those who do need it. Though, changing `features` is much beyond this change, but I will open a separate issue about this once I find the time, as I ended up finding a lot of implicit kernel configuration requirements hence think there's room for improvement.

2. Aside what I said above, I don't think a custom kernel can be compiled without `allowImportFromDerivation = true`, thus this could be considered fine. Why is this required, I don't know. 

3. I agree this would be helpful, but even more helpful would be to have a flag with `manualConfig` to apply the required changes automatically. Nevertheless, it'd be nice to know the source package which produced the error, because when you get 30 of these, it'd be nice to know which package caused the most requirements. But also, have an optional comment field explaining why something must be the way it is. E.g., for `zram` to work it must be a module (instead of a `yes`), because modularization allows the parameters to be re-set during boot. Similar situations exist for the opposite case. I think the reasoning for these cases would be great to come in the source code, and not only as wiki page knowledge at Gentoo's.

So, aside of the style change requested above, should all the three set aside for now? I can open separate issues for each, referencing this PR, and maybe people with more insight into the implementation can comment on them.

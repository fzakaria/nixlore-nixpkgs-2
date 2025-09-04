From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: config.zswap
Date: Thu, 04 Sep 2025 13:15:38 +0000
Message-ID: <119244.c3253670371@nixpkgs.nixlore.dev>
In-Reply-To: <119244@nixpkgs.nixlore.dev>
References: <119244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119244#issuecomment-3253670371
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I proposed a generic method to set sysfs values a while ago at [#391329](https://github.com/NixOS/nixpkgs/pull/391329), but it may still need some feedback and refinement.
> 
> [@illdefined](https://github.com/illdefined) it looks like your PR was recently merged 3 weeks ago, have you had any chance to revisit this afterwards?
> 
>     * [nixos/config/sysfs: init module #391329](https://github.com/NixOS/nixpkgs/pull/391329)
> 
> 
> Per comments from [@pigsinablanket](https://github.com/pigsinablanket) and [@ShamrockLee](https://github.com/ShamrockLee) , it seems simple now. Would a module still be helpful at all?
> 
> > I tested enabling zswap with boot.kernel.sysfs.module.zswap.parameters.enabled = 1; and it worked and was persistent through a reboot.
> 
>     * [nixos/config/sysfs: init module #391329 (comment)](https://github.com/NixOS/nixpkgs/pull/391329#issuecomment-2835817431)

If a module were to just map options to sysfs parameters, then it wouldn’t make sense in my opinion. It could be useful if there is a common use case with reasonable default parameters, or if a more complex (but common) setup is required.

With the new sysfs module, the parameters can simply be configured like this for example:

```nix
boot.kernel.sysfs = {
  module.zswap.parameters = {
    enabled = true;
    zpool = "zsmalloc";
    compressor = "zstd";
  };
};
```

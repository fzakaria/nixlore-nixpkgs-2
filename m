From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: config.zswap
Date: Sun, 15 Jun 2025 08:45:44 +0000
Message-ID: <119244.c2973595590@nixpkgs.nixlore.dev>
In-Reply-To: <119244@nixpkgs.nixlore.dev>
References: <119244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119244#issuecomment-2973595590
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thoughts on how we might want to move forward?

My preference:
Do nothing and document it on the wiki on how to configure it via boot.kernelParams https://wiki.nixos.org/wiki/Swap#Zswap_swap_cache.

It would be good to include the solution by @oxalica to the Wiki.
```
{
  systemd.tmpfiles.settings."zswap" = {
    "/sys/module/zswap/parameters/enabled"."w-".argument = "1";
    "/sys/module/zswap/parameters/zpool"."w-".argument = "zsmalloc"; # Already the default algo for new kernels.
  };
}
```

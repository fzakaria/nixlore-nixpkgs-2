From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-next: new function to ease testing the newest kernels
Date: Sun, 17 Jan 2021 10:20:06 +0000
Message-ID: <98865.rc559134659@nixpkgs.nixlore.dev>
In-Reply-To: <98865.patch.25ffbb973bfc@nixpkgs.nixlore.dev>
References: <98865@nixpkgs.nixlore.dev> <98865.patch.25ffbb973bfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98865#discussion_r559134659
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-next.nix b/pkgs/os-specific/linux/kernel/linux-next.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/snapshot/linux-next-next-${date}.tar.gz";
> +    inherit sha256;
> +  };
> +
> +  # Should the testing kernels ever be built on Hydra?
> +  extraMeta.hydraPlatforms = [];

```suggestion
```

Since it's a function at the top level, hydra won't even know how to build it.

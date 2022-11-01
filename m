From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_testing: 6.0-rc5 -> 6.1-rc3
Date: Tue, 01 Nov 2022 14:25:34 +0000
Message-ID: <198783.rc1010489955@nixpkgs.nixlore.dev>
In-Reply-To: <198783.patch.cce5b627399e@nixpkgs.nixlore.dev>
References: <198783@nixpkgs.nixlore.dev> <198783.patch.cce5b627399e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198783#discussion_r1010489955
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -544,7 +544,6 @@ let
>        CGROUP_RDMA    = whenAtLeast "4.11" yes;
>  
>        MEMCG                    = yes;
> -      MEMCG_SWAP               = yes;

You want to say `whenOlder "6.1" yes` instead of just removing it.

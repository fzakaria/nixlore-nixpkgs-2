From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpdk-kmods: init at 2021-04-21
Date: Tue, 08 Jun 2021 19:59:16 +0000
Message-ID: <126060.rc647753144@nixpkgs.nixlore.dev>
In-Reply-To: <126060.rc647548621@nixpkgs.nixlore.dev>
References: <126060@nixpkgs.nixlore.dev> <126060.rc647548621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126060#discussion_r647753144
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20675,7 +20675,7 @@ in
>  
>      digimend = callPackage ../os-specific/linux/digimend { };
>  
> -    dpdk = callPackage ../os-specific/linux/dpdk { };
> +    dpdk-kmods = callPackage ../os-specific/linux/dpdk-kmods { };

The old file is still to build the userspace library (look for `dpdk =` in `all-packages.nix`). I am not sure if someone wants to re-introduce the dpdk attribute again later because there is still one kernel module (kni) in it. However right now it does not really build with all kernel versions.

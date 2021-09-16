From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: Init at 4.14
Date: Thu, 16 Sep 2021 22:47:56 +0000
Message-ID: <128592.rc710549432@nixpkgs.nixlore.dev>
In-Reply-To: <128592.rc660455667@nixpkgs.nixlore.dev>
References: <128592@nixpkgs.nixlore.dev> <128592.rc660455667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128592#discussion_r710549432
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    url = "https://www.nasm.us/pub/nasm/releasebuilds/${version_nasm}/${tar_name_nasm}";
> +    sha256 = "1l1gxs5ncdbgz91lsl4y7w5aapask3w02q9inayb2m5bwlwq6jrw";
> +  };
> +
> +  git_coreboot = fetchgit {
> +    url = "https://review.coreboot.org/coreboot";
> +    rev = "refs/tags/${version_coreboot}";
> +    sha256 = "12ki8ffdnh1xir8j5z81rxlr9qhi7lk1mjq1n4yhh1nq1nsxnh6f";

It seems `leaveDotGit` has some problems which are the reason for the different hash. I switched to fetchurl for now.

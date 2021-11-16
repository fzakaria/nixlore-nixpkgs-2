From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _7zz: 22.00 -> 22.01; build on macOS
Date: Tue, 16 Nov 2021 15:01:53 +0000
Message-ID: <146010.rc750362638@nixpkgs.nixlore.dev>
In-Reply-To: <146010.patch.d383e90ace64@nixpkgs.nixlore.dev>
References: <146010@nixpkgs.nixlore.dev> <146010.patch.d383e90ace64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146010#discussion_r750362638
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -1,23 +1,30 @@
> [...]
> +let
> +  # we need https://github.com/nidud/asmc/tree/master/source/asmc/linux in order
> +  # to build with the optimized assembler but that doesn't support building with
> +  # GCC: https://github.com/nidud/asmc/issues/8
> +  makefile = {
> +    "aarch64-darwin" = "../../cmpl_mac_arm64.mak";
> +    "x86_64-darwin" = "../../cmpl_mac_x64.mak";
> +  }.${stdenv.hostPlatform.system} or "../../cmpl_gcc.mak";

I really like that code. Very clean and great to understand!

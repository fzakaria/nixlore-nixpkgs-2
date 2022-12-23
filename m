From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix nix-env -f . -qaP --attr pkgsCross.aarch64-multiplatform --out-path
Date: Fri, 23 Dec 2022 16:48:14 +0000
Message-ID: <207315.rc1056492859@nixpkgs.nixlore.dev>
In-Reply-To: <207315.rc1055792731@nixpkgs.nixlore.dev>
References: <207315@nixpkgs.nixlore.dev> <207315.rc1055792731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207315#discussion_r1056492859
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -971,7 +971,8 @@ with pkgs;
>    makeShellWrapper = makeSetupHook
>      { deps = [ dieHook ];
>        substitutions = {
> -        shell = targetPackages.runtimeShell;
> +        # targetPackages.runtimeShell only exists when pkgs == targetPackages (when targetPackages is not  __raw)

https://github.com/NixOS/nixpkgs/blob/2622e90437c7e30c08a8edd80ffbcdd78edc7493/pkgs/stdenv/booter.nix#L118-L140 the set only contains stdenv

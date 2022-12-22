From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix nix-env -f . -qaP --attr pkgsCross.aarch64-multiplatform --out-path
Date: Thu, 22 Dec 2022 19:37:25 +0000
Message-ID: <207315.rc1055792731@nixpkgs.nixlore.dev>
In-Reply-To: <207315.patch.065b54ffabce@nixpkgs.nixlore.dev>
References: <207315@nixpkgs.nixlore.dev> <207315.patch.065b54ffabce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207315#discussion_r1055792731
X-GitHub-Login: Mindavi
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

What does targetPackages is not __raw mean?

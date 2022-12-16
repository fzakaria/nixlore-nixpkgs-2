From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/21]_rocm-related:_5.4.0_=E2=86=92_5.4.1_&_various?= =?utf-8?q?_fixes/changes?=
Date: Fri, 16 Dec 2022 19:24:48 +0000
Message-ID: <206421.rc1051084788@nixpkgs.nixlore.dev>
In-Reply-To: <206421.patch.9e0472e20658@nixpkgs.nixlore.dev>
References: <206421@nixpkgs.nixlore.dev> <206421.patch.9e0472e20658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206421#discussion_r1051084788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/rocm/llvm.nix b/pkgs/development/compilers/llvm/rocm/llvm.nix
> @@ -1,22 +1,44 @@
> [...]
> +, extraPostPatch ? ""
> +, checkTargets ? [(
> +  lib.optionalString buildTests (
> +    if targetDir == "runtimes"
> +    then "check-runtimes"
> +    else "check-all"
> +  )
> +)]

Overwriting this replaces all the conditional. Not sure if this is a problem here.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 7zz: compile optimized assembly code for x86_64
Date: Sat, 29 Jan 2022 23:48:42 +0000
Message-ID: <157305.rc795105444@nixpkgs.nixlore.dev>
In-Reply-To: <157305.patch.023eed8d6fa8@nixpkgs.nixlore.dev>
References: <157305@nixpkgs.nixlore.dev> <157305.patch.023eed8d6fa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157305#discussion_r795105444
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/uasm/default.nix b/pkgs/development/compilers/uasm/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    sha256 = "sha256-Aohwrcb/KTKUFFpfmqVDPNjJh1dMYSNnBJ2eFaP20pM=";
> +  };
> +
> +  patches = [
> +    # fix `dbgcv.c:*:*: fatal error: direct.h: No such file or directory`
> +    (fetchpatch {
> +      name = "fix_build_dbgcv_c_on_unix.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/Terraspace/UASM/pull/154.patch";

That isn't merged yet so we need to fetch each commit separate.

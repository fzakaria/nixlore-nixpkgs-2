From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ldc: bump; dmd: bump, fix on Darwin, cleanup
Date: Sat, 10 Dec 2022 16:59:07 +0000
Message-ID: <185507.rc1045108941@nixpkgs.nixlore.dev>
In-Reply-To: <185507.patch.89caeb83f674@nixpkgs.nixlore.dev>
References: <185507@nixpkgs.nixlore.dev> <185507.patch.89caeb83f674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185507#discussion_r1045108941
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/generic.nix b/pkgs/development/compilers/dmd/generic.nix
> @@ -0,0 +1,250 @@
> [...]
> +    #   https://issues.dlang.org/show_bug.cgi?id=23317
> +    rm dmd/test/runnable/cdvecfill.sh
> +    rm dmd/test/compilable/cdcmp.d
> +
> +    # Grep'd string changed with gdb 12
> +    #   https://issues.dlang.org/show_bug.cgi?id=23198
> +    substituteInPlace druntime/test/exceptions/Makefile \
> +      --replace 'in D main (' 'in _Dmain ('

BTW started to update dmd in oldDDerivations to 2.100.2 and spent half a day troubleshooting this problem, before it occured to me to just use the work here :D.

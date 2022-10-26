From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ldc: bump; dmd: bump, fix on Darwin, cleanup
Date: Wed, 26 Oct 2022 17:01:22 +0000
Message-ID: <185507.rc1005951681@nixpkgs.nixlore.dev>
In-Reply-To: <185507.rc1004618427@nixpkgs.nixlore.dev>
References: <185507@nixpkgs.nixlore.dev> <185507.rc1004618427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185507#discussion_r1005951681
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/generic.nix b/pkgs/development/compilers/dmd/generic.nix
> @@ -0,0 +1,255 @@
> [...]
> +
> +  # https://issues.dlang.org/show_bug.cgi?id=19553
> +  hardeningDisable = [ "fortify" ];
> +
> +  # Not using patches option to make it easy to patch, for example, dmd and
> +  # Phobos at same time if that's required
> +  patchPhase = ''
> +    runHook prePatch

I've moved the patches from manual patch calls with `--directory` arguments into `patches` with the `fetchpatch`-equivalent options (`stripLen` & `extraPrefix`), tested by building 2.087.0. I hope the comment was just about how to fetch & apply these with the way the `srcs` are composited (or rather not-composited), because I can't think of anything else that would require such a weird handling.

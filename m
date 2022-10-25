From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ldc: bump; dmd: bump, fix on Darwin, cleanup
Date: Tue, 25 Oct 2022 15:09:31 +0000
Message-ID: <185507.rc1004618427@nixpkgs.nixlore.dev>
In-Reply-To: <185507.patch.89caeb83f674@nixpkgs.nixlore.dev>
References: <185507@nixpkgs.nixlore.dev> <185507.patch.89caeb83f674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185507#discussion_r1004618427
X-GitHub-Login: SuperSandro2000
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

This is unexpected and we shouldn't do that. Can we move this to postPatch?

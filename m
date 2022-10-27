From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ldc: bump; dmd: bump, fix on Darwin, cleanup
Date: Thu, 27 Oct 2022 18:04:59 +0000
Message-ID: <185507.rc1007204746@nixpkgs.nixlore.dev>
In-Reply-To: <185507.rc1004618427@nixpkgs.nixlore.dev>
References: <185507@nixpkgs.nixlore.dev> <185507.rc1004618427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185507#discussion_r1007204746
X-GitHub-Login: dukc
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

Yes the comment was about that. I was not aware of the `extraPrefix`/`stripLen` options. Thanks - this is indeed better.

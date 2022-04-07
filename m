From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kvmtool: init at 2021-12-14
Date: Thu, 07 Apr 2022 13:52:54 +0000
Message-ID: <167618.rc845163498@nixpkgs.nixlore.dev>
In-Reply-To: <167618.rc844577362@nixpkgs.nixlore.dev>
References: <167618@nixpkgs.nixlore.dev> <167618.rc844577362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167618#discussion_r845163498
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/kvmtool/default.nix b/pkgs/applications/virtualization/kvmtool/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  # libfd wants that
> +  NIX_CFLAGS_COMPILE = "-DPACKAGE=1 -DPACKAGE_VERSION=1";
> +  enableParallelBuilding = true;
> +  buildPhase = ''
> +    runHook preBuild
> +    # the SHELL passed to the make in our normal build phase is breaking feature detection

Right, the package definition could be reduced by a lot. Thank you.

From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kvmtool: init at 2021-12-14
Date: Thu, 07 Apr 2022 02:20:00 +0000
Message-ID: <167618.rc844577362@nixpkgs.nixlore.dev>
In-Reply-To: <167618.patch.e7dd2d60d6d8@nixpkgs.nixlore.dev>
References: <167618@nixpkgs.nixlore.dev> <167618.patch.e7dd2d60d6d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167618#discussion_r844577362
X-GitHub-Login: NickCao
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

What feature detection may I ask? It seems to build fine with only `makeFlags = [ "prefix=${placeholder "out"}" ];`

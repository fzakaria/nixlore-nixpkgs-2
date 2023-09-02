From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpfm: Fix windows build
Date: Sat, 02 Sep 2023 22:07:52 +0000
Message-ID: <252982.rc1314008580@nixpkgs.nixlore.dev>
In-Reply-To: <252982.patch.a08a688b3725@nixpkgs.nixlore.dev>
References: <252982@nixpkgs.nixlore.dev> <252982.patch.a08a688b3725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252982#discussion_r1314008580
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpfm/default.nix b/pkgs/development/libraries/libpfm/default.nix
> @@ -1,24 +1,34 @@
> [...]
> -    url = "mirror://sourceforge/perfmon2/libpfm4/${pname}-${version}.tar.gz";
> +    url = "mirror://sourceforge/perfmon2/libpfm4/libpfm-${finalAttrs.version}.tar.gz";
>      sha256 = "sha256-0YuXdkx1VSjBBR03bjNUXQ62DG6/hWgENoE/pbBMw9E=";
>    };
>  
> +  # Don't install libpfm.so on windows as it doesn't exist
> +  # This target is created only if `ifeq ($(SYS),Linux)` passes
> +  patches = [ ./fix-windows.patch ];

Upstream?

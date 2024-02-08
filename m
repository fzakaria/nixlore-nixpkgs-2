From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu: init at 2024.03
Date: Thu, 08 Feb 2024 22:19:05 +0000
Message-ID: <244062.rc1483655171@nixpkgs.nixlore.dev>
In-Reply-To: <244062.patch.845c55531fdd@nixpkgs.nixlore.dev>
References: <244062@nixpkgs.nixlore.dev> <244062.patch.845c55531fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244062#discussion_r1483655171
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bambu-unwrapped/package.nix b/pkgs/by-name/ba/bambu-unwrapped/package.nix
> @@ -0,0 +1,237 @@
> [...]
> +, clangFrontends ? [ pkgsi686Linux.llvmPackages_16 ]
> +  # 32bit GCC with a supported major version
> +, gccFrontends ? [ pkgsi686Linux.gcc8 pkgsi686Linux.gcc6 pkgsi686Linux.gcc7 ]
> +}:
> +let
> +  # The clang 9 frontend is currently broken in bambu
> +  supportedLlvmMajorVersions = [ "7" "8" "10" "11" "12" "13" "16" ];
> +  supportedGccMajorVersions = [ "6" "7" "8" ];

Linking where these are defined in a comment would be good

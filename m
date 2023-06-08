From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: init at 1.0.0
Date: Thu, 08 Jun 2023 16:04:50 +0000
Message-ID: <236675.rc1223264257@nixpkgs.nixlore.dev>
In-Reply-To: <236675.patch.51bf16b643df@nixpkgs.nixlore.dev>
References: <236675@nixpkgs.nixlore.dev> <236675.patch.51bf16b643df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236675#discussion_r1223264257
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    nixUnstable
> +    gtest
> +    boost182
> +
> +    llvmPackages.llvm.lib
> +  ];
> +
> +  CXXFLAGS = "-include ${nixUnstable.dev}/include/nix/config.h";

After putting `nixUnstable` header path into CXXFLAGS, putting nixUnstable in `buildInputs` and `nativeBuildInputs` seems not required. Also, it is preferred to specify flags via mesonFlags.

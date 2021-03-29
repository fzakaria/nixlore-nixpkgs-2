From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Mon, 29 Mar 2021 12:16:17 +0000
Message-ID: <117591.rc603243119@nixpkgs.nixlore.dev>
In-Reply-To: <117591.rc601898649@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev> <117591.rc601898649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#discussion_r603243119
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
> @@ -1,26 +1,34 @@
> [...]
>      # `elf-header` is null when libc provides `elf.h`.
> -    nativeBuildInputs = [ perl elf-header ];
> +    nativeBuildInputs = [ perl elf-header ] 
> +    ++ lib.optional stdenvNoCC.hostPlatform.isAndroid [ 
> +      buildPackages.buildPackages.bison
> +      buildPackages.buildPackages.flex
> +      buildPackages.buildPackages.python 
> +    ];

Done.

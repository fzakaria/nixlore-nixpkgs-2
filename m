From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Wed, 20 Jul 2022 01:36:18 +0000
Message-ID: <181723.rc925084806@nixpkgs.nixlore.dev>
In-Reply-To: <181723.rc923996271@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.rc923996271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r925084806
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dwarfs/default.nix b/pkgs/tools/filesystems/dwarfs/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +  cmakeFlags = [
> +    "-DPREFER_SYSTEM_ZSTD=ON"
> +    "-DPREFER_SYSTEM_XXHASH=ON"
> +  ];
> +
> +  nativeBuildInputs = [
> +    bison
> +    boost.dev

Loosely speaking `nativeBuildInputs` is for programs that must be executed at compile time, such as build tools and documentation generators. Everything needed at run time, including libraries and headers, goes in `buildInputs.`

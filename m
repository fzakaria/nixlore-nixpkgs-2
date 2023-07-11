From: "yboettcher" <yboettcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensycl: init at 0.9.4
Date: Tue, 11 Jul 2023 06:40:46 +0000
Message-ID: <236274.rc1259256458@nixpkgs.nixlore.dev>
In-Reply-To: <236274.rc1257580126@nixpkgs.nixlore.dev>
References: <236274@nixpkgs.nixlore.dev> <236274.rc1257580126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236274#discussion_r1259256458
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensycl/default.nix b/pkgs/development/compilers/opensycl/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    libxml2
> +    libffi
> +    makeWrapper
> +  ] ++ extraBuildInput;
> +  # opensycl makes use of clangs internal headers. It's cmake does not successfully discover them automatically on nixos, so we supply the path manually
> +  cmakeFlags = [
> +    "-DCLANG_INCLUDE_PATH=${llvmPackages_15.libclang.dev}/include"
> +  ];

Moved them

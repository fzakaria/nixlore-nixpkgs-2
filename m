From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mount-zip: init at 1.0.8
Date: Thu, 06 Apr 2023 03:03:51 +0000
Message-ID: <222982.rc1159237687@nixpkgs.nixlore.dev>
In-Reply-To: <222982.patch.754fd32de446@nixpkgs.nixlore.dev>
References: <222982@nixpkgs.nixlore.dev> <222982.patch.754fd32de446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222982#discussion_r1159237687
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/mount-zip/default.nix b/pkgs/tools/filesystems/mount-zip/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "+slN5eedSddYKgiNLq4KZ5BXwvGQw9859sVfkcIBYeo=";
> +  };
> +
> +  nativeBuildInputs = [ boost gcc icu libzip pandoc pkg-config ];
> +  buildInputs = [ fuse ];
> +
> +  buildPhase = "make -j $NIX_BUILD_CORES";
> +  installPhase = "make install DESTDIR=$out prefix=";

see https://github.com/NixOS/nixpkgs/issues/65718

From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] iroh: init at 0.1.0
Date: Sun, 30 Oct 2022 18:14:41 +0000
Message-ID: <198678.rc1008906109@nixpkgs.nixlore.dev>
In-Reply-To: <198678.patch.00c21a7528b2@nixpkgs.nixlore.dev>
References: <198678@nixpkgs.nixlore.dev> <198678.patch.00c21a7528b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198678#discussion_r1008906109
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/iroh/default.nix b/pkgs/applications/networking/iroh/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
> +
> +  # link rocksdb dynamically?
> +  ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
> +  ROCKSDB_LIB_DIR = "${rocksdb}/lib";
> +
> +  postPatch = ''

Can you write this as a path with placeholders, using substituteAll to replace the placeholders with `version` before applying a patch? `substituteInFile` is a bit brittle...

From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eunomia-cc: init at 1.0.11
Date: Thu, 05 Oct 2023 17:46:18 +0000
Message-ID: <212119.rc1347780577@nixpkgs.nixlore.dev>
In-Reply-To: <212119.rc1347410749@nixpkgs.nixlore.dev>
References: <212119@nixpkgs.nixlore.dev> <212119.rc1347410749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212119#discussion_r1347780577
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix b/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +    repo = "eunomia-bpf";
> +    rev = "v${version}";
> +    hash = "sha256-UiwS+osyC3gtbQH0bWNsx1p3xYr993/FAZ5d5NKnaBM=";
> +  };
> +
> +  cargoRoot = "compiler/cmd";
> +
> +  cargoLock.lockFile = ./Cargo.lock;

> Have you talked with upstream about why don't they track their Cargo.lock?

Bcz lock file doesn't exist on the top-level of the source tree. Also solved by setting `sourceRoot`.

From: "mxmlnkn" <mxmlnkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Thu, 07 Sep 2023 17:56:03 +0000
Message-ID: <253711.rc1318948013@nixpkgs.nixlore.dev>
In-Reply-To: <253711.rc1318789202@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev> <253711.rc1318789202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#discussion_r1318948013
X-GitHub-Login: mxmlnkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/indexed_gzip/default.nix b/pkgs/development/python-modules/indexed_gzip/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sha256 = "87d26062af4ac66927691b8c82afb961603cb5468593e95c964a9d3409ebfdc2";
> +  };
> +
> +  nativeBuildInputs = [ cython ];
> +
> +  buildInputs = [ zlib ];
> +
> +  checkInputs = [ pytest-runner numpy ];

I have added the changes but I was unable to test them. After waiting 2h or so for LLVM and hundreds of other packages to build, it fails in the middle of compiling hundreds of rust packages because of insufficient disk space, where the "disk" seems to refer to my 6 GiB /run/user/1000 tmpfs mount.

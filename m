From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eunomia-cc: init at 1.0.11
Date: Thu, 05 Oct 2023 17:30:45 +0000
Message-ID: <212119.rc1347764556@nixpkgs.nixlore.dev>
In-Reply-To: <212119.rc1343804697@nixpkgs.nixlore.dev>
References: <212119@nixpkgs.nixlore.dev> <212119.rc1343804697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212119#discussion_r1347764556
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix b/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +    zlib
> +  ];
> +
> +  dontUseCmakeConfigure = true;
> +
> +  preBuild = ''
> +    rm compiler/cmd/build.rs # requires network access
> +    export OUT_DIR=$(pwd)

> > > What is the purpose of this variable? It's name is not good.
> > > This is a [cargo environment variable](https://doc.rust-lang.org/cargo/reference/environment-variables.html), this is set to the folder where the build script should place its output.
> 
> Why is `OUT_DIR` needed? Whatever the reason are, ideally you should explain why you set each of these environment variables in a comment - including `SANDBOX`.

`OUT_DIR` is removed now.

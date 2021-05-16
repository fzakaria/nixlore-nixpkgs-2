From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia: init julia_10-bin and julia_16-bin
Date: Sun, 16 May 2021 18:59:33 +0000
Message-ID: <123188.rc633126074@nixpkgs.nixlore.dev>
In-Reply-To: <123188.patch.351f9114b0b6@nixpkgs.nixlore.dev>
References: <123188@nixpkgs.nixlore.dev> <123188.patch.351f9114b0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123188#discussion_r633126074
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.6-bin.nix b/pkgs/development/compilers/julia/1.6-bin.nix
> @@ -0,0 +1,73 @@
> [...]
> +      url = "https://julialang-s3.julialang.org/bin/linux/x64/${lib.versions.majorMinor version}/julia-${version}-linux-x86_64.tar.gz";
> +      sha256 = "01i5sm4vqb0y5qznql571zap19b42775drrcxnzsyhpaqgg8m23w";
> +    };
> +  }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +
> +  # Julia’s source files are in different locations for source and binary
> +  # releases. Thus we temporarily create a symlink to allow us to share patches
> +  # with source releases.

Same as my other comment.

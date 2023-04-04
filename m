From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Tue, 04 Apr 2023 16:27:16 +0000
Message-ID: <223664.rc1157496843@nixpkgs.nixlore.dev>
In-Reply-To: <223664.patch.bd62420fd387@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev> <223664.patch.bd62420fd387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#discussion_r1157496843
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/extension.nix b/pkgs/development/compilers/cudatoolkit/extension.nix
> @@ -10,11 +10,16 @@ final: prev: let
> [...]
> -  # Instead, it's the back-end toolchain for nvcc to use.
> -  # We also use this to link a compatible libstdc++ (backendStdenv.cc.cc.lib)
> +  # This is what nvcc uses as a backend,
> +  # and it has to be an officially supported one (e.g. gcc11 for cuda11).
> +  #
> +  # It, however, propagates current stdenv's libstdc++ to avoid "GLIBCXX_* not found errors"
> +  # when linked with other C++ libraries.
> +  # E.g. for cudaPackages_11_8 we use gcc11 with gcc12's libstdc++

thanks for explaining! these comments are super useful!

From: "crabtw" <crabtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_13.libcxxStdenv has wrong header search paths
Date: Fri, 24 Dec 2021 08:47:56 +0000
Message-ID: <151879.c1000729292@nixpkgs.nixlore.dev>
In-Reply-To: <151879@nixpkgs.nixlore.dev>
References: <151879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151879#issuecomment-1000729292
X-GitHub-Login: crabtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the problem is https://github.com/llvm/llvm-project/blob/d7b669b3a30345cfcdb2fde2af6f48aa4b94845d/clang/lib/Driver/ToolChains/Gnu.cpp#L2885-L2886 is not replaced with `true` since the pattern is different https://github.com/NixOS/nixpkgs/blob/eecf51e6072bf4dfbd774fc7beb9951b0e9c611d/pkgs/development/compilers/llvm/13/clang/default.nix#L49-L51

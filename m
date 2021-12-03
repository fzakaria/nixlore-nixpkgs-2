From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genmap: init 1.3.0
Date: Fri, 03 Dec 2021 04:44:21 +0000
Message-ID: <148350.rc761643044@nixpkgs.nixlore.dev>
In-Reply-To: <148350.patch.1a768ef4da54@nixpkgs.nixlore.dev>
References: <148350@nixpkgs.nixlore.dev> <148350.patch.1a768ef4da54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148350#discussion_r761643044
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/genmap/default.nix b/pkgs/applications/science/biology/genmap/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  # disable tests & benchmarks as these attempt to fetch googletest
> +  # and googlebenchmark via git
> +  preConfigure = ''
> +    echo > tests/CMakeLists.txt
> +    echo > benchmarks/CMakeLists.txt
> +  '';

A patch that uses the `gtest` package instead would be nice, benchmarks should indeed not be run inside Nixpkgs though.

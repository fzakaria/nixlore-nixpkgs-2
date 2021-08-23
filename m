From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lucenepp: 3.0.7 -> 3.0.8
Date: Mon, 23 Aug 2021 10:42:51 +0000
Message-ID: <134481.rc693860971@nixpkgs.nixlore.dev>
In-Reply-To: <134481.rc693785107@nixpkgs.nixlore.dev>
References: <134481@nixpkgs.nixlore.dev> <134481.rc693785107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134481#discussion_r693860971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lucene++/default.nix b/pkgs/development/libraries/lucene++/default.nix
> @@ -1,28 +1,36 @@
> [...]
>  
> -  cmakeFlags = [ "-DGTEST_INCLUDE_DIR=${gtest}/include" ];
> -  nativeBuildInputs = [ cmake ];
> -  buildInputs = [ boost gtest ];
> +  checkPhase= ''
> +    runHook preCheck
> +    LD_LIBRARY_PATH=$PWD/src/contrib:$PWD/src/core \
> +            src/test/lucene++-tester

> You mean like this ? :

Yeah but that is only useful when using test target.

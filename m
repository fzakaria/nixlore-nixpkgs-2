From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lucenepp: 3.0.7 -> 3.0.8
Date: Mon, 23 Aug 2021 09:10:33 +0000
Message-ID: <134481.rc693797778@nixpkgs.nixlore.dev>
In-Reply-To: <134481.rc693785107@nixpkgs.nixlore.dev>
References: <134481@nixpkgs.nixlore.dev> <134481.rc693785107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134481#discussion_r693797778
X-GitHub-Login: nagy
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

> Did they remove the test target? 

Yes, at least this particular target went away and I couldn't find another one. According to the README they want you to run this binary to run the tests. https://github.com/luceneplusplus/LucenePlusPlus/blob/rel_3.0.8/README.md#to-run-unit-test-suite

> Maybe we can set LD_LIBRARY_PATH in preCheck?

You mean like this ? :
```nix
preCheck = ''
  export LD_LIBRARY_PATH=$PWD/src/contrib:$PWD/src/core
'';
```

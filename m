From: "shnarazk" <shnarazk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwuzla: init at unstable-2021-07-01
Date: Wed, 21 Jul 2021 13:00:32 +0000
Message-ID: <130663.rc673949704@nixpkgs.nixlore.dev>
In-Reply-To: <130663.patch.1894e8d94526@nixpkgs.nixlore.dev>
References: <130663@nixpkgs.nixlore.dev> <130663.patch.1894e8d94526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130663#discussion_r673949704
X-GitHub-Login: shnarazk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/bitwuzla/default.nix b/pkgs/applications/science/logic/bitwuzla/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=ON"
> +    "-DPicoSAT_INCLUDE_DIR=${lib.getDev picosat}/include/picosat"
> +    "-DBtor2Tools_INCLUDE_DIR=${lib.getDev btor2tools}/include/btor2parser"
> +    "-DBtor2Tools_LIBRARIES=${lib.getLib btor2tools}/lib/libbtor2parser.so"
> +    "-DTESTING=YES"

The test phase emits many errors on Darwin.

```
[ RUN      ] TestModelGen.modelgen23                                                                                                                                                                                                 
dyld: Library not loaded: libbitwuzla.dylib                                                                                                                                                                                          
  Referenced from: /tmp/nix-build-bitwuzla-unstable-2021-07-01.drv-0/source/build/bin/bitwuzla                                                                                                                                       
  Reason: image not found                                                                                                                                                                                                            
/tmp/nix-build-bitwuzla-unstable-2021-07-01.drv-0/source/test/test_modelgen.cpp:48: Failure                                                                                                                                          
Expected equality of these values:                                                                                                                                                                                                   
  ret_val                                                                                                                                                                                                                            
    Which is: 512                                                                                                                                                                                                                    
  0                                                                                                                                                                                                                                  
[  FAILED  ] TestModelGen.modelgen23 (130 ms) 
```
(skipped)
```

 99% tests passed, 2 tests failed out of 1147                                                                                                                                                                                         
                                                                                                                                                                                                                                     
Label Time Summary:                                                                                                                                                                                                                  
testcases    = 242.61 sec*proc (1109 tests)                                                                                                                                                                                          
                                                                                                                                                                                                                                     
Total Test time (real) =  94.59 sec                                                                                                                                                                                                  
                                                                                                                                                                                                                                     
The following tests FAILED:                                                                                                                                                                                                          
         21 - modelgen (Failed)                                                                                                                                                                                                      
         22 - modelgensmt2 (Failed)                                                                                                                                                                                                  
Errors while running CTest                                                                                                                                                                                                           
make: *** [Makefile:139: test] Error 8                                                                                                                                                                                               
builder for '/nix/store/l5scsbprx6kj5k85cw2bdhw82mz5grzx-bitwuzla-unstable-2021-07-01.drv' failed with exit code 2                                                                                                                   
error: build of '/nix/store/l5scsbprx6kj5k85cw2bdhw82mz5grzx-bitwuzla-unstable-2021-07-01.drv' failed
```

From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia 1.6.0
Date: Mon, 22 Mar 2021 03:55:41 +0000
Message-ID: <116697.c803742691@nixpkgs.nixlore.dev>
In-Reply-To: <116697@nixpkgs.nixlore.dev>
References: <116697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116697#issuecomment-803742691
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ooh, good catch. I'll give that a try and report back before going to bed tonight :-)

- looks like we need to replace all of stdlib paths to static libs such as
```
    preConfigure = ''
      substituteInPlace stdlib/LibCURL_jll/src/LibCURL_jll.jl \
      --replace 'libcurl = "libcurl.so"' 'libcurl = "${prev.curl.out}/lib/libcurl.so"'
      substituteInPlace stdlib/nghttp2_jll/src/nghttp2_jll.jl \
      --replace 'libnghttp2 = "libnghttp2.so.14"' 'libnghttp2 = "${prev.lib.getLib prev.nghttp2}/lib/libnghttp2.so.14"'
    '';
```
test overlay:
```

final: prev:
{
  julia_15 = prev.julia_15.overrideAttrs (oldAttrs: {
    src = prev.fetchzip {
      url = "https://github.com/JuliaLang/julia/releases/download/v1.6.0-rc3/julia-1.6.0-rc3-full.tar.gz";
      sha256 = "sha256-VhQrs19jYQY+Xd2jEwiCNYoOpOi+3eBKrLuuimKDwlU=";
    };

    preConfigure = ''
      substituteInPlace stdlib/LibCURL_jll/src/LibCURL_jll.jl \
      --replace 'libcurl = "libcurl.so"' 'libcurl = "${prev.curl.out}/lib/libcurl.so"'
      substituteInPlace stdlib/nghttp2_jll/src/nghttp2_jll.jl \
      --replace 'libnghttp2 = "libnghttp2.so.14"' 'libnghttp2 = "${prev.lib.getLib prev.nghttp2}/lib/libnghttp2.so.14"'
    '';

    buildInputs = (oldAttrs.buildInputs or [ ]) ++
      [
        prev.curl
        prev.nghttp2
      ];

    enableParallelBuilding = true;

    LD_LIBRARY_PATH = (oldAttrs.LD_LIBRARY_PATH or [ ]) + prev.lib.makeLibraryPath [
      prev.curl
      prev.nghttp2
    ];

  });
}

```
let me test more to know which Lib should be replaced;

```
Pkg  ──────────────  5.958324 seconds                                                                                    
LazyArtifacts  ────  0.002582 seconds                                                                                    
Stdlibs total  ──── 48.984812 seconds                                                                                    
Sysimage built. Summary:                                                                                                 
Total ───────  83.620692 seconds                                                                                         
Base: ───────  34.633554 seconds 41.4174%                                                                                
Stdlibs: ────  48.984812 seconds 58.5798%                                                                                
Warning: git information unavailable; versioning information limited                                                     
    JULIA usr/lib/julia/sys-o.a                                                                                          
Generating REPL precompile statements... 29/29                                                                           
Executing precompile statements... 1145/1145                                                                             
ERROR: LoadError: AssertionError: n_succeeded > 1200            
```
waiting for disable  enableParallelBuilding = true; to build;

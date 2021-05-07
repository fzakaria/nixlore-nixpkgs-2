From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocaml bytecode compilation issue with zarith and llvm
Date: Fri, 07 May 2021 14:00:29 +0000
Message-ID: <119532.c834424469@nixpkgs.nixlore.dev>
In-Reply-To: <119532@nixpkgs.nixlore.dev>
References: <119532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119532#issuecomment-834424469
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is also possible to reproduce without dune:
```[1] ~/src/bytecode_repro 
$  ocamlfind ocamlc -package llvm -package zarith llvm.cma zarith.cma hello_world.ml -verbose
Effective set of compiler predicates: pkg_llvm,pkg_zarith,autolink,byte
+ ocamlc.opt -verbose -I /nix/store/6lgllwxf3p96da1xs22y68igj5293v5y-ocaml-llvm-8.0.1/lib/ocaml/4.10.2/site-lib/llvm/llvm -I /nix/store/0xkx9bq8cgs8k684jcj9hvvgpfspnc9i-ocaml4.10.2-zarith-1.12/lib/ocaml/4.10.2/site-lib/zarith llvm.cma zarith.cma hello_world.ml
+ gcc -O2 -fno-strict-aliasing -fwrapv -Wall -fno-common -fno-tree-vrp -ffunction-sections -D_FILE_OFFSET_BITS=64 -D_REENTRANT -DCAML_NAME_SPACE  -Wl,-E -o 'a.out'  '-L/nix/store/6lgllwxf3p96da1xs22y68igj5293v5y-ocaml-llvm-8.0.1/lib/ocaml/4.10.2/site-lib/llvm/llvm' '-L/nix/store/0xkx9bq8cgs8k684jcj9hvvgpfspnc9i-ocaml4.10.2-zarith-1.12/lib/ocaml/4.10.2/site-lib/zarith' '-L/nix/store/5dz2lpr38bn87vcxsm4nkphvg5d158mz-ocaml-4.10.2/lib/ocaml' -L/nix/store/6lgllwxf3p96da1xs22y68igj5293v5y-ocaml-llvm-8.0.1/lib/ocaml/4.10.2/site-lib/llvm/llvm/../.. -Wl,-rpath,/nix/store/6lgllwxf3p96da1xs22y68igj5293v5y-ocaml-llvm-8.0.1/lib/ocaml/4.10.2/site-lib/llvm/llvm/../.. -L/nix/store/hpa2wxp7cjxgb5bn44wnhb4aig65s1kg-llvm-8.0.1-lib/lib '-fdebug-prefix-map=/run/user/1000/camlprim553f35.c=camlprim.c' '/run/user/1000/camlprim553f35.c' '-lzarith' '-lgmp' '-lllvm' '-lstdc++' '-lLLVMCore' '-lLLVMBinaryFormat' '-lLLVMSupport' '-lLLVMDemangle' '-lz' '-lrt' '-ldl' '-ltinfo' '-lpthread' '-lm' '-lcamlrun' -I'/nix/store/5dz2lpr38bn87vcxsm4nkphvg5d158mz-ocaml-4.10.2/lib/ocaml' -lm -ldl  -lpthread 
                                                                                                                                                                                              
[1] ~/src/bytecode_repro 
$  ocamlrun a.out
Fatal error: unknown C primitive `llvm_global_succ'
zsh: abort (core dumped)  ocamlrun a.out
```

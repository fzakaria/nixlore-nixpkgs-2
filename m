From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boost: Doesn't cross compile
Date: Wed, 26 Aug 2020 06:02:05 +0000
Message-ID: <96336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96336
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm trying to cross compile boost to riscv64 but it fails.
Only recent versions of boost support riscv64, I think newer than 1.7.0.

**To Reproduce**
```
> nix-build -A pkgsCross.riscv64.boost172                                                                              
these derivations will be built:                                                                                        
  /nix/store/z3c8lgyrxm9wrz8yxy6k92nlfiv7g5am-boost-1.72.0-riscv64-unknown-linux-gnu.drv                                                                                                                                                       
building '/nix/store/z3c8lgyrxm9wrz8yxy6k92nlfiv7g5am-boost-1.72.0-riscv64-unknown-linux-gnu.drv'...                                                                                                                                           
unpacking sources                                           
unpacking source archive /nix/store/j2gfz974aajnzgaym93rgy9nz4i8li42-boost_1_72_0.tar.bz2                                                                                                                                                      
source root is boost_1_72_0
setting SOURCE_DATE_EPOCH to timestamp 1575938743 of file boost_1_72_0/libs/libraries.htm                               
patching sources
applying patch /nix/store/kjlfrnl0wjawyywcnxw53pphw6azdfxl-cmake-paths.patch                                            
patching file tools/boost_install/boost-install.jam                                                                    
updateAutotoolsGnuConfigScriptsPhase                                                                                    
configuring                                                 
configure flags: --prefix=/nix/store/wmbrmy5ama1mr1yqy1f5cq9a329mw2ky-boost-1.72.0-riscv64-unknown-linux-gnu --includedir=\$\(dev\)/include --libdir=\$\(out\)/lib --without-icu
Building Boost.Build engine with toolset gcc... tools/build/src/engine/b2                                                                                                                                                                      
Unicode/ICU support for Boost.Regex?... disabled.                                                                      
Generating Boost.Build configuration in project-config.jam for gcc...                                                                                                                                                                          

Bootstrapping is done. To build, run:                                                                                  

    ./b2                                                   

To generate header files, run:                                                                                         

    ./b2 headers                                           

To adjust configuration, edit 'project-config.jam'.                                                                    
Further information:                                       

   - Command line help:                                    
     ./b2 --help                                           

   - Getting started guide:                                
     http://www.boost.org/more/getting_started/unix-variants.html                                                                                                                                                                              

   - Boost.Build documentation:                                                                                        
     http://www.boost.org/build/                                                                                       

building                                                   
/nix/store/k8bnrn7mamxn7apys3bfgb967bmmz7nb-stdenv-linux/setup: line 1302: ./b2: cannot execute binary file: Exec format error
builder for '/nix/store/z3c8lgyrxm9wrz8yxy6k92nlfiv7g5am-boost-1.72.0-riscv64-unknown-linux-gnu.drv' failed with exit code 126
error: build of '/nix/store/z3c8lgyrxm9wrz8yxy6k92nlfiv7g5am-boost-1.72.0-riscv64-unknown-linux-gnu.drv' failed                                                                                                                                
```

**Expected behavior**
I expect the bootstrap script to build `b2` for the build platform so that it can be run during the compilation and successfully build the package for riscv64.

**Notify maintainers**
@shlevy @peti

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.13, NixOS, 20.09pre218613.ae6bdcc5358 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.3`
 - nixpkgs: `/nix/store/17h9mdgqxb5hb9razx8m9i1hip0hc20a-source`

Maintainer information:
```yaml
attribute:
- boost172
- boost171
- boost170
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96336

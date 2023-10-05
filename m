From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: silence error on non-x86_64 with clang
Date: Thu, 05 Oct 2023 14:14:09 +0000
Message-ID: <251447.r1659982025@nixpkgs.nixlore.dev>
In-Reply-To: <251447@nixpkgs.nixlore.dev>
References: <251447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251447#pullrequestreview-1659982025
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the staging commit this is based on has broken something related to Clang 16.

```
-- Check for working C compiler: /nix/store/a8n2mxmb2pv5z9zmxw53v6r7zx3[21/1884]
ng-wrapper-16.0.6/bin/clang - broken                                            
CMake Error at /nix/store/96yvirb7vsa847xgrj8kp9x3fw4gixyi-cmake-3.26.4/share/cm
ake-3.26/Modules/CMakeTestCCompiler.cmake:67 (message):                           The C compiler                        
                                        
    "/nix/store/a8n2mxmb2pv5z9zmxw53v6r7zx3nsh7y-clang-wrapper-16.0.6/bin/clang"
                    
  is not able to compile a simple test program.
                    
  It fails with the following output:                                           
                                                                                
    Change Dir: /tmp/nix-build-libcxxabi-16.0.6.drv-0/libcxxabi-src-16.0.6/runti
mes/build/CMakeFiles/CMakeScratch/TryCompile-LprYEu
         
    Run Build Command(s):/nix/store/ypfdjxc16m3g9iqiw8sjk1mjxixgszg7-ninja-1.11.
1/bin/ninja -v cmTC_56d1d && [1/2] /nix/store/a8n2mxmb2pv5z9zmxw53v6r7zx3nsh7y-clang-wrapper-16.0.6/bin/clang    -MD -MT CMakeFiles/cmTC_56d1d.dir/testCCompiler
.c.o -MF CMakeFiles/cmTC_56d1d.dir/testCCompiler.c.o.d -o CMakeFiles/cmTC_56d1d.dir/testCCompiler.c.o -c /tmp/nix-build-libcxxabi-16.0.6.drv-0/libcxxabi-src-16.
0.6/runtimes/build/CMakeFiles/CMakeScratch/TryCompile-LprYEu/testCCompiler.c        [2/2] : && /nix/store/a8n2mxmb2pv5z9zmxw53v6r7zx3nsh7y-clang-wrapper-16.0.6/
bin/clang  -Wl,-search_paths_first -Wl,-headerpad_max_install_names -nostdlib CM
akeFiles/cmTC_56d1d.dir/testCCompiler.c.o -o cmTC_56d1d   && :
    FAILED: cmTC_56d1d 
    : && /nix/store/a8n2mxmb2pv5z9zmxw53v6r7zx3nsh7y-clang-wrapper-16.0.6/bin/cl
ang  -Wl,-search_paths_first -Wl,-headerpad_max_install_names -nostdlib CMakeFil
es/cmTC_56d1d.dir/testCCompiler.c.o -o cmTC_56d1d   && :
    ld: dynamic main executables must link with libSystem.dylib for architecture
 arm64
    clang-16: error: linker command failed with exit code 1 (use -v to see invoc
ation)
    ninja: build stopped: subcommand failed.
    
    

  

  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:10 (project)
                                                                                                                                                                
-- Configuring incomplete, errors occurred!                                     
error: builder for '/nix/store/aa6rm3h1jibcsgn2k1pv7c73i7kbf5v1-libcxxabi-16.0.6
.drv' failed with exit code 1;
```

Hopefully rebasing on a newer staging commit fixes that?

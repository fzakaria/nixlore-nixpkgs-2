From: "BBBSnowball" <BBBSnowball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bison: Test failures while building with qemu-binfmt (e.g. armv7l-linux)
Date: Wed, 12 Jan 2022 21:45:16 +0000
Message-ID: <154308.c1011480410@nixpkgs.nixlore.dev>
In-Reply-To: <154308@nixpkgs.nixlore.dev>
References: <154308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154308#issuecomment-1011480410
X-GitHub-Login: BBBSnowball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[user@hetzner-temp:~/nixpkgs]$ nix build -f. bash --argstr system armv7l-linux                       
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
error: builder for '/nix/store/jfgnli3r88r276cj6iimg4swpkak2h4r-bison-3.8.2.drv' failed with exit code 2;
       last 10 log lines:                                                                           
       >    To: <bug-bison@gnu.org>                                                                 
       >    Subject: [GNU Bison 3.8.2] testsuite: 2 64 314 failed
       >                                                                                            
       > You may investigate any problem if you feel able to do so, in which                                                                                                                            
       > case the test suite provides a good starting point.  Its output may
       > be found below `tests/testsuite.dir'.                                                      
       >                                                                                                                                                                                                       > make[1]: *** [Makefile:13927: installcheck-local] Error 1                                                                                                                                             > make[1]: Leaving directory '/build/bison-3.8.2'                                                                                                                                                       > make: *** [Makefile:10377: installcheck-recursive] Error 1                                                                                                                                            For full logs, run 'nix log /nix/store/jfgnli3r88r276cj6iimg4swpkak2h4r-bison-3.8.2.drv'.                                                                                                        
error: 1 dependencies of derivation '/nix/store/a2ar6n8v4nf7criwv4yw5s6mxbm5ll8j-bash-5.1-p12.drv' failed to build                                                                                      
                                                                                                    
[user@hetzner-temp:~/nixpkgs]$ git status                                                           
On branch master                                                                                    
Your branch is up to date with 'origin/master'.                                                     
                                                                                                    
nothing to commit, working tree clean                                                                                                                                                                   
                                                                                                    
[user@hetzner-temp:~/nixpkgs]$ git rev-parse HEAD                                                    
fdbd3db45c58b7f04da9ace7c6d42e9ef03bd78f
```
`nix-build . -A bash --argstr system armv7l-linux` has the same result.

Build system is a Hetzner VM (CPX51) with config `github:BBBSnowball/nixcfg#nixosConfigurations.hetzner-temp.config.system.build.toplevel` plus `boot.binfmt.emulatedSystems = [ "armv7l-linux" ];`.

The failed tests are:
```
  2: Invalid number of arguments                     FAILED (input.at:29)
 64: Deprecated directives                           FAILED (input.at:3031)
314: Invalid uses of %empty                          FAILED (actions.at:192)
```

From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: R built with MKL computes incorrect results
Date: Tue, 17 Nov 2020 06:12:55 +0000
Message-ID: <104026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104026
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I built R using MKL for both BLAS and LAPACK based on this new approach https://github.com/NixOS/nixpkgs/pull/83888. R works but computes incorrect results for matrix operations (tested on matrix multiplication).

**To Reproduce**
Steps to reproduce the behavior:
```
let                                                                                                                                                                              
  pkgs = (import (builtins.fetchGit (import ./pinned-nixpkgs.nix)) ) {                                                                                                           
    config = {                                                                                                                                                                   
      allowUnfree = true;                                                                                                                                                        
      doCheckByDefault = false;                                                                                                                                                  
    };                                                                                                                                                                           
                                                                                                                                                                                 
    overlays = [                                                                                                                                                                 
      (self: super: {                                                                                                                                                        
         blas = super.blas.override {                                                                                                                                            
           blasProvider = super.mkl;                                                                                                                                             
         };                                                                                                                                                                      
         lapack = super.lapack.override {                                                                                                                                        
           lapackProvider = super.mkl;                                                                                                                                           
         };                                                                                                                                                                      
      })                                                                                                                                                                         
                                                                                                                                                                                 
      (self: super: rec {                                                                                                                                                        
         R = (                                                                                                                                                                   
           super.R.overrideAttrs (oldAttrs: rec {                                                                                                                                                                                                                                                                                                              
             doCheck = false;                                                                                                                                                    
             doInstallCheck = false;                                                                                                                                             
          })                                                                                                                                                                     
        );                                                                                                                                                                       
      })];                                                                                                                                                                       
  };                                                                                                                                                                             
                                                                                                                                                                                 
in with pkgs; rec {                                                                                                                                                                                                                                                                                                                                           
    rEnv = rWrapper.override {                                                                                                                                                   
      packages = with rPackages; [                                                                                                                                               
        # to get/set the number of threads                                                                                                                                       
        mRMRe ];                                                                                                                                                                 
    };                                                                                                                                                                           
}
```
where `pinned-nixpkgs.nix` is:
```
{                                                                                                                                                                                
  name = "nixpkgs-unstable-2020-11-16";                                                                                                                                          
  url = "https://github.com/nixos/nixpkgs";                                                                                                                                      
  ref = "refs/heads/nixpkgs-unstable";                                                                                                                                           
  rev = "dd1b7e377f6d77ddee4ab84be11173d3566d6a18";                                                                                                                              
}          
```
Note that I had to turn the tests off (`doCheck`, `doInstallCheck`). With tests on the build freezes on testing the examples for `stats` package.

Here is the test. I ran the same matrix multiplication 1000 times and counted all the different results. I never had results greater than 30.
```
> res <- rep(0, 30)
> mat <- matrix(data = rep(1,30000), nrow = 10000, ncol = 3)
> vect <- c(1,-1,3)
> for (i in 1:1000) { r <- (mat %*% vect)[1]; res[[r]] <- res[[r]] + 1 }
> res
 [1]   0   0  26   0   0  51   0   0  82   0   0 143   0   0  96   0   0 114   0
[20]   0 146   0   0 342   0   0   0   0   0   0
```
The result is different every time. It has to be 3. This time only 26 out of 1000 were correct.

**Expected behavior**
Here is the same code running in Microsoft R Open which also uses MKL:
```
> for (i in 1:1000) { r <- (mat %*% vect)[1]; res[[r]] <- res[[r]] + 1 }
> res
 [1]    0    0 1000    0    0    0    0    0    0    0    0    0    0    0    0
[16]    0    0    0    0    0    0    0    0    0    0    0    0    0    0    0
```
**Additional context**
I got the same correct result with blas/lapack set to either `lapack-reference` or `openblasCompat`. I wonder if other packages built with MKL have the same issue.

**Notify maintainers**
(based on last commits to R)
@matthewbauer @r-ryantm @matthiasbeyer @jabranham

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-1127.19.1.el7.x86_64, Red Hat Enterprise Linux Server, 7.8 (Maipo)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(nixadm): `"nixpkgs-21.03pre243895.72b9660dc18"`
 - nixpkgs: `/u/nixadm/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
attribute:
  - R
  - mkl
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104026

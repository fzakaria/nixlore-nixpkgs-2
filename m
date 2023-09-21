From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replaceStdenv & pyhton & old gccStdenv & gcc10Stdenv
Date: Thu, 21 Sep 2023 06:46:30 +0000
Message-ID: <256433.c1728950533@nixpkgs.nixlore.dev>
In-Reply-To: <256433@nixpkgs.nixlore.dev>
References: <256433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256433#issuecomment-1728950533
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @Artturin, thnx for the help.

Yup, gfortran is the culprit. I've tried several options.

1. Option 1
```
           scipy = super2.scipy.override {                                                                                                                                                                                                  
              gfortran = super.gfortran10;                                                                                                                                                                                                   
            };           
```
gives cc 10.5.0

2. Option 2:

``` default-gcc-version = 10; ```

throws an error:
```
 error: attribute 'libgcc' missing                                                                                                                                                                                                     
                                                                                                                                                                                                                                             
       at /home/void/nixpkgs/pkgs/stdenv/linux/default.nix:648:71:                                                                                                                                                                           
                                                                                                                                                                                                                                             
          647|         ++  [ linuxHeaders # propagated from .dev                                                                                                                                                                             
          648|             binutils gcc gcc.cc gcc.cc.lib gcc.expand-response-params gcc.cc.libgcc glibc.passthru.libgcc                                                                                                                     
             |                                                                       ^                                                                                                                                                       
          649|           ]                                    
```
3. Options 3
 
``` gcc = super.gcc10Stdenv.cc```

throws the same err in 2.

I've tried also gcc =  super.buildPackages.gcc10; with no luck.

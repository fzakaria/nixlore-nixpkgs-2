From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: "Something has gone wrong." (cannot login)
Date: Sun, 11 Oct 2020 22:37:22 +0000
Message-ID: <100030.c706778354@nixpkgs.nixlore.dev>
In-Reply-To: <100030@nixpkgs.nixlore.dev>
References: <100030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100030#issuecomment-706778354
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build fails.
> 
> ```
> tar: chromium-86.0.4240.75/third_party/llvm/llvm/lib/Analysis/LazyBranchProbabilityInfo.cpp: Cannot open: No such file or directory
> tar: chromium-86.0.4240.75/third_party/llvm/llvm/lib/Analysis: Cannot mkdir: No space left on device
> tar: chromium-86.0.4240.75/third_party/llvm/llvm/lib/Analysis/CallPrinter.cpp: Cannot open: No such file or directory
> potrace: build/svg-bw/1f34b.svg: No space left on device
> tar: chromium-86.0.4240.75/third_party/llvm/llvm/lib/Analysis: Cannot mkdir: No space left on device
> tar: chromium-86.0.4240.75/third_party/llvm/llvm/lib/Analysis/ObjCARCAnalysisUtils.cpp: Cannot open: No such file or directory
> tar: chromium-86.0.4240.75/third_party/llvm/llvm/lib/Analysis: Cannot mkdir: No space left on device
> tar: chromium-86.0.4240.75/third_party/llvm/llvm/lib/Analysis/LazyBlockFrequencyInfo.cpp: Cannot open: No such file or directory
> tar: chromium-86.0.4240.75/third_party/llvm/llvm/lib/Analysis: Cannot mkdir: No space left on device
> make: *** [Makefile:115: build/svg-bw/1f34b.svg] Error 2
> tar: chromium-86.0.4240.75/third_party/llvm/llvm/lib/Analysis/TargetTransformInfo.cpp: Cannot open: No such file or directory
> ```
> 
> Not sure where it needs space. Maybe in `/tmp`?
> 
> ```
> [davidak@gaming:~]$ dfc
> FILESYSTEM               (=) USED      FREE (-)  %USED AVAILABLE  TOTAL MOUNTED ON     
> devtmpfs                 [--------------------]   0.0%      1.6G   1.6G /dev           
> tmpfs                    [====----------------]  18.5%     12.8G  15.7G /dev/shm       
> tmpfs                    [=-------------------]   0.1%      7.8G   7.8G /run           
> tmpfs                    [=-------------------]   0.0%     15.7G  15.7G /run/wrappers  
> +-4bc7-9155-6f030d661461 [===================-]  91.0%     40.4G 449.6G /              
> +-4bc7-9155-6f030d661461 [===================-]  91.0%     40.4G 449.6G /nix/store     
> tmpfs                    [--------------------]   0.0%      4.0M   4.0M /sys/fs/cgroup 
> tmpfs                    [=-------------------]   0.0%     15.6G  15.7G /tmp           
> tmpfs                    [=-------------------]   0.0%      3.1G   3.1G /run/user/1000
> ```
> 
> **Update**: Yes, it's this issue again. #54707

Really? I believe I based the branch off nixos-20.09 so it shouldn't need to build chromium.

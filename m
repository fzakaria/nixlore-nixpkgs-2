From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add llvm packages 15
Date: Tue, 24 Jan 2023 19:57:22 +0000
Message-ID: <209536.c1402526648@nixpkgs.nixlore.dev>
In-Reply-To: <209536@nixpkgs.nixlore.dev>
References: <209536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209536#issuecomment-1402526648
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> llvm package has failing tests on x86_84-linux:
> 
> ```
> ********************
> Failed Tests (23):
>   LLVM :: tools/llvm-exegesis/X86/analysis-cluster-stabilization-config.test
>   LLVM :: tools/llvm-exegesis/X86/analysis-cluster-stabilization.test
>   LLVM :: tools/llvm-exegesis/X86/analysis-clustering-algorithms.test
>   LLVM :: tools/llvm-exegesis/X86/analysis-epsilons.test
>   LLVM :: tools/llvm-exegesis/X86/analysis-inconsistencies-uops-backwards.test
>   LLVM :: tools/llvm-exegesis/X86/analysis-inconsistencies-uops.test
>   LLVM :: tools/llvm-exegesis/X86/analysis-naive-cluster-stabilization.test
>   LLVM :: tools/llvm-exegesis/X86/analysis-naive-clusterization-same-opcode-different-sched-class.test
>   LLVM :: tools/llvm-exegesis/X86/analysis-naive-clusterization.test
>   LLVM :: tools/llvm-exegesis/X86/analysis-noise.test
>   LLVM :: tools/llvm-exegesis/X86/analysis-same-cluster-for-ops-in-different-sched-clusters.test
>   LLVM :: tools/llvm-exegesis/X86/analysis-uops-backwards.test
>   LLVM :: tools/llvm-exegesis/X86/analysis-uops.test
>   LLVM-Unit :: ExecutionEngine/MCJIT/./MCJITTests/0/10
>   LLVM-Unit :: ExecutionEngine/MCJIT/./MCJITTests/1/10
>   LLVM-Unit :: ExecutionEngine/MCJIT/./MCJITTests/2/10
>   LLVM-Unit :: ExecutionEngine/MCJIT/./MCJITTests/3/10
>   LLVM-Unit :: ExecutionEngine/MCJIT/./MCJITTests/4/10
>   LLVM-Unit :: ExecutionEngine/MCJIT/./MCJITTests/5/10
>   LLVM-Unit :: ExecutionEngine/MCJIT/./MCJITTests/6/10
>   LLVM-Unit :: ExecutionEngine/MCJIT/./MCJITTests/7/10
>   LLVM-Unit :: ExecutionEngine/MCJIT/./MCJITTests/8/10
>   LLVM-Unit :: ExecutionEngine/MCJIT/./MCJITTests/9/10
> 
> 
> Testing Time: 1256.17s
>   Skipped          :     7
>   Unsupported      :  1523
>   Passed           : 47486
>   Expectedly Failed:   152
>   Failed           :    23
> 
> 1 warning(s) in tests
> make[3]: *** [CMakeFiles/check-all.dir/build.make:71: CMakeFiles/check-all] Error 1
> make[3]: Leaving directory '/build/llvm-src-15.0.6/llvm/build'
> make[2]: *** [CMakeFiles/Makefile2:9246: CMakeFiles/check-all.dir/all] Error 2
> make[2]: Leaving directory '/build/llvm-src-15.0.6/llvm/build'
> make[1]: *** [CMakeFiles/Makefile2:9253: CMakeFiles/check-all.dir/rule] Error 2
> make[1]: Leaving directory '/build/llvm-src-15.0.6/llvm/build'
> make: *** [Makefile:228: check-all] Error 2
> ```

Ok I will try those but it is strange the linked PR with zig didn't caught it. I have x86-64-linux so I will try ro fix those issues first.

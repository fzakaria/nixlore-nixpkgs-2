From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mypy: compile with mypyc
Date: Mon, 30 Nov 2020 16:35:02 +0000
Message-ID: <105462.c735897519@nixpkgs.nixlore.dev>
In-Reply-To: <105462@nixpkgs.nixlore.dev>
References: <105462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105462#issuecomment-735897519
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To illustrate the advantage, here is the `perf stat` for `mypy` from `master` checking a moderately sized Python codebase:

```
 Performance counter stats for 'result/bin/mypy «redacted»':

     217502.555807      task-clock (msec)         #    1.000 CPUs utilized          
               704      context-switches          #    0.003 K/sec                  
                 0      cpu-migrations            #    0.000 K/sec                  
           171,363      page-faults               #    0.788 K/sec                  
 1,080,701,702,560      cycles                    #    4.969 GHz                    
 1,662,325,108,477      instructions              #    1.54  insn per cycle         
   379,739,736,485      branches                  # 1745.909 M/sec                  
     7,531,505,307      branch-misses             #    1.98% of all branches        

     217.594915343 seconds time elapsed
```

And here for this PR:

```
 Performance counter stats for 'result/bin/mypy «redacted»':

      42234.077128      task-clock (msec)         #    1.000 CPUs utilized          
                60      context-switches          #    0.001 K/sec                  
                 0      cpu-migrations            #    0.000 K/sec                  
           146,279      page-faults               #    0.003 M/sec                  
   208,946,235,716      cycles                    #    4.947 GHz                    
   205,834,101,324      instructions              #    0.99  insn per cycle         
    55,392,870,039      branches                  # 1311.568 M/sec                  
       627,015,962      branch-misses             #    1.13% of all branches        

      42.235955573 seconds time elapsed
```

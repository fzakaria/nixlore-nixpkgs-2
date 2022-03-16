From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `julia_17-bin` build failure on x86_64-linux as of `e517a35b`
Date: Wed, 16 Mar 2022 19:08:10 +0000
Message-ID: <164424.c1069507427@nixpkgs.nixlore.dev>
In-Reply-To: <164424@nixpkgs.nixlore.dev>
References: <164424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164424#issuecomment-1069507427
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a better error message this time:
```
Error in testset misc:
[1186](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1186)
Error During Test at none:1
[1187](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1187)
  Got exception outside of a @test
[1188](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1188)
  ProcessExitedException(3)
[1189](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1189)
  Stacktrace:
[1190](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1190)
    [1] try_yieldto(undo::typeof(Base.ensure_rescheduled))
[1191](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1191)
      @ Base ./task.jl:777
[1192](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1192)
    [2] wait()
[1193](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1193)
      @ Base ./task.jl:837
[1194](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1194)
    [3] wait(c::Base.GenericCondition{ReentrantLock})
[1195](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1195)
      @ Base ./condition.jl:123
[1196](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1196)
    [4] take_buffered(c::Channel{Any})
[1197](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1197)
      @ Base ./channels.jl:389
[1198](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1198)
    [5] take!(c::Channel{Any})
[1199](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1199)
      @ Base ./channels.jl:383
[1200](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1200)
    [6] take!(::Distributed.RemoteValue)
[1201](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1201)
      @ Distributed /nix/store/a39bbk3a5qsp40d2bkxg235cpy1z608d-julia-bin-1.7.2/share/julia/stdlib/v1.7/Distributed/src/remotecall.jl:730
[1202](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1202)
    [7] remotecall_fetch(::Function, ::Distributed.Worker, ::String, ::Vararg{String}; kwargs::Base.Pairs{Symbol, UInt128, Tuple{Symbol}, NamedTuple{(:seed,), Tuple{UInt128}}})
[1203](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1203)
      @ Distributed /nix/store/a39bbk3a5qsp40d2bkxg235cpy1z608d-julia-bin-1.7.2/share/julia/stdlib/v1.7/Distributed/src/remotecall.jl:465
[1204](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1204)
    [8] remotecall_fetch(::Function, ::Int64, ::String, ::Vararg{String}; kwargs::Base.Pairs{Symbol, UInt128, Tuple{Symbol}, NamedTuple{(:seed,), Tuple{UInt128}}})
[1205](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1205)
      @ Distributed /nix/store/a39bbk3a5qsp40d2bkxg235cpy1z608d-julia-bin-1.7.2/share/julia/stdlib/v1.7/Distributed/src/remotecall.jl:496
[1206](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1206)
    [9] macro expansion
[1207](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1207)
      @ /nix/store/a39bbk3a5qsp40d2bkxg235cpy1z608d-julia-bin-1.7.2/share/julia/test/runtests.jl:242 [inlined]
[1208](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1208)
   [10] (::var"#37#47"{Vector{Task}, var"#print_testworker_errored#43"{ReentrantLock, Int64, Int64}, var"#print_testworker_stats#41"{ReentrantLock, Int64, Int64, Int64, Int64, Int64, Int64}, Vector{Any}, Dict{String, DateTime}})()
[1209](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1209)
      @ Main ./task.jl:423
[1210](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1210)
ERROR: LoadError: Test run finished with errors
[1211](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1211)
in expression starting at /nix/store/a39bbk3a5qsp40d2bkxg235cpy1z608d-julia-bin-1.7.2/share/julia/test/runtests.jl:93
[1212](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1212)
error: builder for '/nix/store/rqm0y9pag6fk3ladpwlh6lbxafwkq35f-julia-bin-1.7.2.drv' failed with exit code 1;
[1213](https://github.com/samuela/nixpkgs-upkeep/runs/5569527831?check_suite_focus=true#step:11:1213)
```
but it's still not super informative. 

I'm pretty sure that it's getting killed due to OOM issues. Is there any way that we can restrict the number of test runners when invoking nix-build?

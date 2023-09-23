From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typesense: 0.25.0 -> 0.25.1
Date: Sat, 23 Sep 2023 13:04:27 +0000
Message-ID: <256800.r1640901058@nixpkgs.nixlore.dev>
In-Reply-To: <256800@nixpkgs.nixlore.dev>
References: <256800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256800#pullrequestreview-1640901058
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait the tests are failing on ofborg:
```
machine # Stack trace of thread 907:
machine # #0  0x00005632eb424014 _ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE5emptyEv (typesense-server + 0x260d014)
machine # #1  0x00005632ea601a6f _ZN6google10LogMessage4InitEPKciiMS0_FvvE (typesense-server + 0x17eaa6f)
machine # #2  0x00005632ea6010db _ZN6google10LogMessageC2EPKcii (typesense-server + 0x17ea0db)
machine # #3  0x00005632ea6057e5 _ZN6google15LogMessageFatalC2EPKci (typesense-server + 0x17ee7e5)
machine # #4  0x00005632ea3b5ca2 _ZN4bvar6detail16SamplerCollector22create_sampling_threadEv (typesense-server + 0x159eca2)
machine # #5  0x00005632ea3b5b62 _ZN4bvar6detail16SamplerCollectorC1Ev (typesense-server + 0x159eb62)
machine # #6  0x00005632ea3b628e _ZN5butil17GetLeakySingletonIN4bvar6detail16SamplerCollectorEE22create_leaky_singletonEv (typesense-server + 0x159f28e)
machine # #7  0x00007faed1bc9c57 __pthread_once_slow (libc.so.6 + 0x8ac57)
machine # #8  0x00005632ea3b5fe2 _ZN5butil19get_leaky_singletonIN4bvar6detail16SamplerCollectorEEEPT_v (typesense-server + 0x159efe2)
machine # #9  0x00005632ea3b58cd _ZN4bvar6detail7Sampler8scheduleEv (typesense-server + 0x159e8cd)
machine # #10 0x00005632ea07a3ce _ZN4bvar7ReducerIlNS_6detail5AddToIlEENS1_9MinusFromIlEEE11expose_implERKN5butil16BasicStringPieceINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEESH_NS_13DisplayFilterE (typesense-server + 0x12633ce)
machine # #11 0x00005632ea06a254 _ZN4bvar8Variable6exposeERKN5butil16BasicStringPieceINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEENS_13DisplayFilterE (typesense-server + 0x1253254)
machine # #12 0x00005632ea06f81a _ZN4bvar5AdderIlEC1ERKN5butil16BasicStringPieceINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE (typesense-server + 0x125881a)
machine # #13 0x00005632ea0693b0 _Z41__static_initialization_and_destruction_0ii (typesense-server + 0x12523b0)
machine # #14 0x00005632ea0696c6 _GLOBAL__sub_I_node.cpp (typesense-server + 0x12526c6)
machine # #15 0x00005632eb45f78d __libc_csu_init (typesense-server + 0x264878d)
machine # #16 0x00007faed1b62b63 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x23b63)
machine # #17 0x00005632e926019e _start (typesense-server + 0x44919e)
machine # ELF object binary architecture: AMD x86-64
machine # 
machine # [    7.400041] systemd[1]: typesense.service: Main process exited, code=dumped, status=11/SEGV
machine # [    7.400870] systemd[1]: typesense.service: Failed with result 'core-dump'.
```

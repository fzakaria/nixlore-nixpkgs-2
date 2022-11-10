From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkrg: init at 0.9.5
Date: Thu, 10 Nov 2022 04:44:47 +0000
Message-ID: <159830.c1309766953@nixpkgs.nixlore.dev>
In-Reply-To: <159830@nixpkgs.nixlore.dev>
References: <159830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159830#issuecomment-1309766953
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chivay I see there one problem on `ofborg` with `linuxKernel.packages.linux_rt_5_10.lkrg`:
Logs here: https://logs.nix.ci/?key=nixos/nixpkgs.159830&attempt_id=a1a87ac0-e150-4674-853b-63202e3052ab
```
In file included from /build/source/src/modules/ksyms/p_resolve_ksym.c:19:
/build/source/src/modules/ksyms/../../p_lkrg_main.h:438:3: error: #error "LKRG does not support RT kernels (PREEMPT_RT is enabled)"
  438 |  #error "LKRG does not support RT kernels (PREEMPT_RT is enabled)"
      |   ^~~~~
  CC [M]  /build/source/src/modules/database/p_database.o
make[3]: *** [/nix/store/vy02sj1y4lq6k4a9l5pbqbdc7lkbilnd-linux-5.10.152-rt75-dev/lib/modules/5.10.152-rt75/source/scripts/Makefile.build:286: /build/source/src/modules/ksyms/p_resolve_ksym.o] Error 1
make[2]: *** [/nix/store/vy02sj1y4lq6k4a9l5pbqbdc7lkbilnd-linux-5.10.152-rt75-dev/lib/modules/5.10.152-rt75/source/Makefile:1837: /build/source] Error 2
make[1]: *** [/nix/store/vy02sj1y4lq6k4a9l5pbqbdc7lkbilnd-linux-5.10.152-rt75-dev/lib/modules/5.10.152-rt75/source/Makefile:185: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/vy02sj1y4lq6k4a9l5pbqbdc7lkbilnd-linux-5.10.152-rt75-dev/lib/modules/5.10.152-rt75/build'
```

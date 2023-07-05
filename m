From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Use response-expanded params in pie test
Date: Wed, 05 Jul 2023 22:52:25 +0000
Message-ID: <239331.c1622639674@nixpkgs.nixlore.dev>
In-Reply-To: <239331@nixpkgs.nixlore.dev>
References: <239331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239331#issuecomment-1622639674
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsLLVM.bash` compiles

output of reproducer when not patchWrapper linker
```
[mthese 2 derivations will be built:
[m  /nix/store/x2084qzdhq4n7g07b7sn89qasg91swq9-lld-wrapper-11.1.0.drv
[m  /nix/store/l853srffmg8nxkgs8wzwf9kqsn2iimdb-nixpkgs-hardening-bug.drv
[mbuilding '/nix/store/x2084qzdhq4n7g07b7sn89qasg91swq9-lld-wrapper-11.1.0.drv'...
[m[2mlld-wrapper> [22munpacking sources
[m[2mlld-wrapper> [22mpatching sources
[m[2mlld-wrapper> [22mupdateAutotoolsGnuConfigScriptsPhase
[m[2mlld-wrapper> [22minstalling
[m[2mlld-wrapper> [22mpost-installation fixup
[m[2mlld-wrapper> [22mshrinking RPATHs of ELF executables and libraries in /nix/store/p74qqyhvb8nzyaqb4d4kd3cx7wl5rmid-lld-wrapper-11.1.0
[m[2mlld-wrapper> [22mchecking for references to /build/ in /nix/store/p74qqyhvb8nzyaqb4d4kd3cx7wl5rmid-lld-wrapper-11.1.0...
[m[2mlld-wrapper> [22mpatching script interpreter paths in /nix/store/p74qqyhvb8nzyaqb4d4kd3cx7wl5rmid-lld-wrapper-11.1.0
[m[2mlld-wrapper> [22mUsing dynamic linker: '/nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib/ld-linux-x86-64.so.2'
[mbuilding '/nix/store/l853srffmg8nxkgs8wzwf9kqsn2iimdb-nixpkgs-hardening-bug.drv'...
[m[2mnixpkgs-hardening-bug> [22munpacking sources
[m[2mnixpkgs-hardening-bug> [22mpatching sources
[m[2mnixpkgs-hardening-bug> [22mupdateAutotoolsGnuConfigScriptsPhase
[m[2mnixpkgs-hardening-bug> [22mconfiguring
[m[2mnixpkgs-hardening-bug> [22mno configure script, doing nothing
[m[2mnixpkgs-hardening-bug> [22mbuilding
[m[2mnixpkgs-hardening-bug> [22m+ set -eu -o pipefail +o posix
[m[2mnixpkgs-hardening-bug> [22m+ shopt -s nullglob
[m[2mnixpkgs-hardening-bug> [22m+ ((  0 >= 7  ))
[m[2mnixpkgs-hardening-bug> [22m+ path_backup=/nix/store/sprx92b3v49if4m7wi7iahclfsi4nwvn-patchelf-0.15.0/bin:/nix/store/rzhpy402dbc2kpk3xz87csnm0xiaw53b-gcc-wrapper-12.3.0/bin:/nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-g
[mcc-12.3.0/bin:/nix/store/hhcnwljvhlg4ib1k7zc27pg23611sh64-glibc-2.37-8-bin/bin:/nix/store/c2bq8xsayc90s33fd5xbm1vh5lrmwcfq-coreutils-9.3/bin:/nix/store/3n3qgli8lzyp7ks3798h8dlbysngjwqv-binutils-wrapper-2.40/bin:/n
[mix/store/zsvpmlddl2i5mpzm031a99xfpn410m5b-binutils-2.40/bin:/nix/store/c2bq8xsayc90s33fd5xbm1vh5lrmwcfq-coreutils-9.3/bin:/nix/store/dq11g3lzkl5bxrjy9y6x1pjxkxx6z91f-findutils-4.9.0/bin:/nix/store/xwchhp6yh1s1m1zk
[mkzfqc8dwfprlz6mi-diffutils-3.10/bin:/nix/store/n31qkcw7f4jkkl0crczd6hiyy8sdjaz5-gnused-4.9/bin:/nix/store/yw3g789y5fpmxbzgkhs4nv7xdnyklsjd-gnugrep-3.11/bin:/nix/store/l69xigsqwjhlfl45h59ih69r1ni44xli-gawk-5.2.2/bi
[mn:/nix/store/61fb45v0p9rgpg8k4bmkd7wz187454f9-gnutar-1.34/bin:/nix/store/zh1g9lzd8wpgcjxcvm3y4a6dwjy50dym-gzip-1.12/bin:/nix/store/118gd5v4dr5zsmqkd4bigp3j5vhmdmn5-bzip2-1.0.8-bin/bin:/nix/store/xqgd14chbnrqyi0080
[mkkyzsxwsi3hvld-gnumake-4.4.1/bin:/nix/store/51sszqz1d9kpx480scb1vllc00kxlx79-bash-5.2-p15/bin:/nix/store/sf1434s0vamnwa1ms1az7nn6z5qg5kqc-patch-2.7.6/bin:/nix/store/j9mafmdr7vmbvwznmd8axg7vgqn93m11-xz-5.4.3-bin/bi
[mn:/nix/store/fqi9n7p5rrzqansqb64zf92c2g0hk0hk-file-5.44/bin
[m[2mnixpkgs-hardening-bug> [22m+ '[' -n /nix/store/c2bq8xsayc90s33fd5xbm1vh5lrmwcfq-coreutils-9.3 ']'
[m[2mnixpkgs-hardening-bug> [22m+ PATH=/nix/store/c2bq8xsayc90s33fd5xbm1vh5lrmwcfq-coreutils-9.3/bin
[m[2mnixpkgs-hardening-bug> [22m+ source /nix/store/p74qqyhvb8nzyaqb4d4kd3cx7wl5rmid-lld-wrapper-11.1.0/nix-support/utils.bash
[m[2mnixpkgs-hardening-bug> [22m+ '[' -z '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ source /nix/store/p74qqyhvb8nzyaqb4d4kd3cx7wl5rmid-lld-wrapper-11.1.0/nix-support/add-flags.sh
[m[2mnixpkgs-hardening-bug> [22m++ var_templates_list=(NIX_IGNORE_LD_THROUGH_GCC NIX_LDFLAGS NIX_LDFLAGS_BEFORE NIX_DYNAMIC_LINKER NIX_LDFLAGS_AFTER NIX_LDFLAGS_HARDEN NIX_HARDENING_ENABLE)
[m[2mnixpkgs-hardening-bug> [22m++ var_templates_bool=(NIX_SET_BUILD_ID NIX_DONT_SET_RPATH)
[m[2mnixpkgs-hardening-bug> [22m++ accumulateRoles
[m[2mnixpkgs-hardening-bug> [22m++ role_suffixes=()
[m[2mnixpkgs-hardening-bug> [22m++ declare -ga role_suffixes
[m[2mnixpkgs-hardening-bug> [22m++ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m++ '[' 1 ']'
[m[2mnixpkgs-hardening-bug> [22m++ role_suffixes+=('')
[m[2mnixpkgs-hardening-bug> [22m++ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m++ for var in "${var_templates_list[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarList NIX_IGNORE_LD_THROUGH_GCC ''
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarListGeneric ' ' NIX_IGNORE_LD_THROUGH_GCC ''
[m[2mnixpkgs-hardening-bug> [22m++ local 'sep= '
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ local var=NIX_IGNORE_LD_THROUGH_GCC
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ role_suffixes=('')
[m[2mnixpkgs-hardening-bug> [22m++ local -a role_suffixes
[m[2mnixpkgs-hardening-bug> [22m++ local outputVar=NIX_IGNORE_LD_THROUGH_GCC_x86_64_unknown_linux_gnu
[m[2mnixpkgs-hardening-bug> [22m++ declare -gx NIX_IGNORE_LD_THROUGH_GCC_x86_64_unknown_linux_gnu+=
[m[2mnixpkgs-hardening-bug> [22m++ for suffix in "${role_suffixes[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ local inputVar=NIX_IGNORE_LD_THROUGH_GCC
[m[2mnixpkgs-hardening-bug> [22m++ '[' -v NIX_IGNORE_LD_THROUGH_GCC ']'
[m[2mnixpkgs-hardening-bug> [22m++ for var in "${var_templates_list[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarList NIX_LDFLAGS ''
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarListGeneric ' ' NIX_LDFLAGS ''
[m[2mnixpkgs-hardening-bug> [22m++ local 'sep= '
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ local var=NIX_LDFLAGS
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ role_suffixes=('')
[m[2mnixpkgs-hardening-bug> [22m++ local -a role_suffixes
[m[2mnixpkgs-hardening-bug> [22m++ local outputVar=NIX_LDFLAGS_x86_64_unknown_linux_gnu
[m[2mnixpkgs-hardening-bug> [22m++ declare -gx NIX_LDFLAGS_x86_64_unknown_linux_gnu+=
[m[2mnixpkgs-hardening-bug> [22m++ for suffix in "${role_suffixes[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ local inputVar=NIX_LDFLAGS
[m[2mnixpkgs-hardening-bug> [22m++ '[' -v NIX_LDFLAGS ']'
[m[2mnixpkgs-hardening-bug> [22m++ export 'NIX_LDFLAGS_x86_64_unknown_linux_gnu+=-rpath /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug/lib '
[m[2mnixpkgs-hardening-bug> [22m++ NIX_LDFLAGS_x86_64_unknown_linux_gnu+='-rpath /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug/lib '
[m[2mnixpkgs-hardening-bug> [22m++ for var in "${var_templates_list[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarList NIX_LDFLAGS_BEFORE ''
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarListGeneric ' ' NIX_LDFLAGS_BEFORE ''
[m[2mnixpkgs-hardening-bug> [22m++ local 'sep= '
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ local var=NIX_LDFLAGS_BEFORE
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ role_suffixes=('')
[m[2mnixpkgs-hardening-bug> [22m++ local -a role_suffixes
[m[2mnixpkgs-hardening-bug> [22m++ local outputVar=NIX_LDFLAGS_BEFORE_x86_64_unknown_linux_gnu
[m[2mnixpkgs-hardening-bug> [22m++ declare -gx NIX_LDFLAGS_BEFORE_x86_64_unknown_linux_gnu+=
[m[2mnixpkgs-hardening-bug> [22m++ for suffix in "${role_suffixes[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ local inputVar=NIX_LDFLAGS_BEFORE
[m[2mnixpkgs-hardening-bug> [22m++ '[' -v NIX_LDFLAGS_BEFORE ']'
[m[2mnixpkgs-hardening-bug> [22m++ for var in "${var_templates_list[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarList NIX_DYNAMIC_LINKER ''
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarListGeneric ' ' NIX_DYNAMIC_LINKER ''
[m[2mnixpkgs-hardening-bug> [22m++ local 'sep= '
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ local var=NIX_DYNAMIC_LINKER
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ role_suffixes=('')
[m[2mnixpkgs-hardening-bug> [22m++ local -a role_suffixes
[m[2mnixpkgs-hardening-bug> [22m++ local outputVar=NIX_DYNAMIC_LINKER_x86_64_unknown_linux_gnu
[m[2mnixpkgs-hardening-bug> [22m++ declare -gx NIX_DYNAMIC_LINKER_x86_64_unknown_linux_gnu+=
[m[2mnixpkgs-hardening-bug> [22m++ for suffix in "${role_suffixes[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ local inputVar=NIX_DYNAMIC_LINKER
[m[2mnixpkgs-hardening-bug> [22m++ '[' -v NIX_DYNAMIC_LINKER ']'
[m[2mnixpkgs-hardening-bug> [22m++ for var in "${var_templates_list[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarList NIX_LDFLAGS_AFTER ''
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarListGeneric ' ' NIX_LDFLAGS_AFTER ''
[m[2mnixpkgs-hardening-bug> [22m++ local 'sep= '
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ local var=NIX_LDFLAGS_AFTER
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ role_suffixes=('')
[m[2mnixpkgs-hardening-bug> [22m++ local -a role_suffixes
[m[2mnixpkgs-hardening-bug> [22m++ local outputVar=NIX_LDFLAGS_AFTER_x86_64_unknown_linux_gnu
[m[2mnixpkgs-hardening-bug> [22m++ declare -gx NIX_LDFLAGS_AFTER_x86_64_unknown_linux_gnu+=
[m[2mnixpkgs-hardening-bug> [22m++ for suffix in "${role_suffixes[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ local inputVar=NIX_LDFLAGS_AFTER
[m[2mnixpkgs-hardening-bug> [22m++ '[' -v NIX_LDFLAGS_AFTER ']'
[m[2mnixpkgs-hardening-bug> [22m++ for var in "${var_templates_list[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarList NIX_LDFLAGS_HARDEN ''
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarListGeneric ' ' NIX_LDFLAGS_HARDEN ''
[m[2mnixpkgs-hardening-bug> [22m++ local 'sep= '
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ local var=NIX_LDFLAGS_HARDEN
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ role_suffixes=('')
[m[2mnixpkgs-hardening-bug> [22m++ local -a role_suffixes
[m[2mnixpkgs-hardening-bug> [22m++ local outputVar=NIX_LDFLAGS_HARDEN_x86_64_unknown_linux_gnu
[m[2mnixpkgs-hardening-bug> [22m++ declare -gx NIX_LDFLAGS_HARDEN_x86_64_unknown_linux_gnu+=
[m[2mnixpkgs-hardening-bug> [22m++ for suffix in "${role_suffixes[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ local inputVar=NIX_LDFLAGS_HARDEN
[m[2mnixpkgs-hardening-bug> [22m++ '[' -v NIX_LDFLAGS_HARDEN ']'
[m[2mnixpkgs-hardening-bug> [22m++ for var in "${var_templates_list[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarList NIX_HARDENING_ENABLE ''
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarListGeneric ' ' NIX_HARDENING_ENABLE ''
[m[2mnixpkgs-hardening-bug> [22m++ local 'sep= '
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ local var=NIX_HARDENING_ENABLE
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ role_suffixes=('')
[m[2mnixpkgs-hardening-bug> [22m++ local -a role_suffixes
[m[2mnixpkgs-hardening-bug> [22m++ local outputVar=NIX_HARDENING_ENABLE_x86_64_unknown_linux_gnu
[m[2mnixpkgs-hardening-bug> [22m++ declare -gx NIX_HARDENING_ENABLE_x86_64_unknown_linux_gnu+=
[m[2mnixpkgs-hardening-bug> [22m++ for suffix in "${role_suffixes[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ local inputVar=NIX_HARDENING_ENABLE
[m[2mnixpkgs-hardening-bug> [22m++ '[' -v NIX_HARDENING_ENABLE ']'
[m[2mnixpkgs-hardening-bug> [22m++ export NIX_HARDENING_ENABLE_x86_64_unknown_linux_gnu+=pie
[m[2mnixpkgs-hardening-bug> [22m++ NIX_HARDENING_ENABLE_x86_64_unknown_linux_gnu+=pie
[m[2mnixpkgs-hardening-bug> [22m++ for var in "${var_templates_bool[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarBool NIX_SET_BUILD_ID ''
[m[2mnixpkgs-hardening-bug> [22m++ local var=NIX_SET_BUILD_ID
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ role_suffixes=('')
[m[2mnixpkgs-hardening-bug> [22m++ local -a role_suffixes
[m[2mnixpkgs-hardening-bug> [22m++ local outputVar=NIX_SET_BUILD_ID_x86_64_unknown_linux_gnu
[m[2mnixpkgs-hardening-bug> [22m++ declare -gxi NIX_SET_BUILD_ID_x86_64_unknown_linux_gnu+=0
[m[2mnixpkgs-hardening-bug> [22m++ for suffix in "${role_suffixes[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ local inputVar=NIX_SET_BUILD_ID
[m[2mnixpkgs-hardening-bug> [22m++ '[' -v NIX_SET_BUILD_ID ']'
[m[2mnixpkgs-hardening-bug> [22m++ for var in "${var_templates_bool[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarBool NIX_DONT_SET_RPATH ''
[m[2mnixpkgs-hardening-bug> [22m++ local var=NIX_DONT_SET_RPATH
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ role_suffixes=('')
[m[2mnixpkgs-hardening-bug> [22m++ local -a role_suffixes
[m[2mnixpkgs-hardening-bug> [22m++ local outputVar=NIX_DONT_SET_RPATH_x86_64_unknown_linux_gnu
[m[2mnixpkgs-hardening-bug> [22m++ declare -gxi NIX_DONT_SET_RPATH_x86_64_unknown_linux_gnu+=0
[m[2mnixpkgs-hardening-bug> [22m++ for suffix in "${role_suffixes[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ local inputVar=NIX_DONT_SET_RPATH
[m[2mnixpkgs-hardening-bug> [22m++ '[' -v NIX_DONT_SET_RPATH ']'
[m[2mnixpkgs-hardening-bug> [22m++ '[' -e /nix/store/p74qqyhvb8nzyaqb4d4kd3cx7wl5rmid-lld-wrapper-11.1.0/nix-support/libc-ldflags ']'
[m[2mnixpkgs-hardening-bug> [22m++ NIX_LDFLAGS_x86_64_unknown_linux_gnu+=' -L/nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib '
[m[2mnixpkgs-hardening-bug> [22m++ '[' -z '' ']'
[m[2mnixpkgs-hardening-bug> [22m++ '[' -e /nix/store/p74qqyhvb8nzyaqb4d4kd3cx7wl5rmid-lld-wrapper-11.1.0/nix-support/ld-set-dynamic-linker ']'
[m[2mnixpkgs-hardening-bug> [22m++ NIX_DYNAMIC_LINKER_x86_64_unknown_linux_gnu=/nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib/ld-linux-x86-64.so.2
[m[2mnixpkgs-hardening-bug> [22m++ '[' -e /nix/store/p74qqyhvb8nzyaqb4d4kd3cx7wl5rmid-lld-wrapper-11.1.0/nix-support/libc-ldflags-before ']'
[m[2mnixpkgs-hardening-bug> [22m++ export NIX_BINTOOLS_WRAPPER_FLAGS_SET_x86_64_unknown_linux_gnu=1
[m[2mnixpkgs-hardening-bug> [22m++ NIX_BINTOOLS_WRAPPER_FLAGS_SET_x86_64_unknown_linux_gnu=1
[m[2mnixpkgs-hardening-bug> [22m+ expandResponseParams -o /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug @/nix/store/9qr1bi41l8qm75z60485lwayx39g6q2p-responsefile src.o
[m[2mnixpkgs-hardening-bug> [22m+ params=('-o' '/nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug' '@/nix/store/9qr1bi41l8qm75z60485lwayx39g6q2p-responsefile' 'src.o')
[m[2mnixpkgs-hardening-bug> [22m+ declare -ga params
[m[2mnixpkgs-hardening-bug> [22m+ local arg
[m[2mnixpkgs-hardening-bug> [22m+ for arg in "$@"
[m[2mnixpkgs-hardening-bug> [22m+ [[ -o == @* ]]
[m[2mnixpkgs-hardening-bug> [22m+ for arg in "$@"
[m[2mnixpkgs-hardening-bug> [22m+ [[ /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug == @* ]]
[m[2mnixpkgs-hardening-bug> [22m+ for arg in "$@"
[m[2mnixpkgs-hardening-bug> [22m+ [[ @/nix/store/9qr1bi41l8qm75z60485lwayx39g6q2p-responsefile == @* ]]
[m[2mnixpkgs-hardening-bug> [22m+ '[' -x /nix/store/g5ykqf2b1xc4qpwqdsbbpi9hfd7apzza-expand-response-params/bin/expand-response-params ']'
[m[2mnixpkgs-hardening-bug> [22m+ readarray -d '' params
[m[2mnixpkgs-hardening-bug> [22m++ /nix/store/g5ykqf2b1xc4qpwqdsbbpi9hfd7apzza-expand-response-params/bin/expand-response-params -o /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug @/nix/store/9qr1bi41l8qm
[m75z60485lwayx39g6q2p-responsefile src.o
[m[2mnixpkgs-hardening-bug> [22m+ return 0
[m[2mnixpkgs-hardening-bug> [22m+ [[ -n '' ]]
[m[2mnixpkgs-hardening-bug> [22m++ checkLinkType -o /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug -shared src.o
[m[2mnixpkgs-hardening-bug> [22m++ local arg
[m[2mnixpkgs-hardening-bug> [22m++ type=dynamic
[m[2mnixpkgs-hardening-bug> [22m++ for arg in "$@"
[m[2mnixpkgs-hardening-bug> [22m++ [[ -o = -static ]]
[m[2mnixpkgs-hardening-bug> [22m++ [[ -o = -static-pie ]]
[m[2mnixpkgs-hardening-bug> [22m++ for arg in "$@"
[m[2mnixpkgs-hardening-bug> [22m++ [[ /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug = -static ]]
[m[2mnixpkgs-hardening-bug> [22m++ [[ /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug = -static-pie ]]
[m[2mnixpkgs-hardening-bug> [22m++ for arg in "$@"
[m[2mnixpkgs-hardening-bug> [22m++ [[ -shared = -static ]]
[m[2mnixpkgs-hardening-bug> [22m++ [[ -shared = -static-pie ]]
[m[2mnixpkgs-hardening-bug> [22m++ for arg in "$@"
[m[2mnixpkgs-hardening-bug> [22m++ [[ src.o = -static ]]
[m[2mnixpkgs-hardening-bug> [22m++ [[ src.o = -static-pie ]]
[m[2mnixpkgs-hardening-bug> [22m++ echo dynamic
[m[2mnixpkgs-hardening-bug> [22m+ linkType=dynamic
[m[2mnixpkgs-hardening-bug> [22m+ [[ 1 = 1 ]]
[m[2mnixpkgs-hardening-bug> [22m+ [[ -n /nix/store ]]
[m[2mnixpkgs-hardening-bug> [22m+ [[ -z '' ]]
[m[2mnixpkgs-hardening-bug> [22m+ rest=()
[m[2mnixpkgs-hardening-bug> [22m+ nParams=4
[m[2mnixpkgs-hardening-bug> [22m+ declare -i n=0
[m[2mnixpkgs-hardening-bug> [22m+ ((  0 < 4  ))
[m[2mnixpkgs-hardening-bug> [22m+ p=-o
[m[2mnixpkgs-hardening-bug> [22m+ p2=/nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug
[m[2mnixpkgs-hardening-bug> [22m+ '[' -o = -L/ ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' -o = -L ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' -o = -rpath ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' -o = -dynamic-linker ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' -o = -syslibroot ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' -o = /LIBPATH:/ ']'
[m[2mnixpkgs-hardening-bug> [22m+ [[ -o =~ ^/[^:]*/ ]]
[m[2mnixpkgs-hardening-bug> [22m+ '[' -o = --sysroot ']'
[m[2mnixpkgs-hardening-bug> [22m+ rest+=("$p")
[m[2mnixpkgs-hardening-bug> [22m+ n+=1
[m[2mnixpkgs-hardening-bug> [22m+ ((  1 < 4  ))
[m[2mnixpkgs-hardening-bug> [22m+ p=/nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug
[m[2mnixpkgs-hardening-bug> [22m+ p2=-shared
[m[2mnixpkgs-hardening-bug> [22m+ '[' /ni = -L/ ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug = -L ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug = -rpath ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug = -dynamic-linker ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug = -syslibroot ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' /nix/store = /LIBPATH:/ ']'
[m[2mnixpkgs-hardening-bug> [22m+ [[ /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug =~ ^/[^:]*/ ]]
[m[2mnixpkgs-hardening-bug> [22m+ badPath /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug
[m[2mnixpkgs-hardening-bug> [22m+ local p=/nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug
[m[2mnixpkgs-hardening-bug> [22m+ '[' / '!=' / ']'
[m[2mnixpkgs-hardening-bug> [22m+ test /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug '!=' /dev/null -a /8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug = /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkg
[my9-nixpkgs-hardening-bug -a /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug = /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug -a /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixp
[mkgs-hardening-bug = /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug -a /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug = /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hard
[mening-bug -a /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug = /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug -a /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-b
[mug = /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug -a /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug = /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug
[m[2mnixpkgs-hardening-bug> [22m+ '[' /nix/stor = --sysroot ']'
[m[2mnixpkgs-hardening-bug> [22m+ rest+=("$p")
[m[2mnixpkgs-hardening-bug> [22m+ n+=1
[m[2mnixpkgs-hardening-bug> [22m+ ((  2 < 4  ))
[m[2mnixpkgs-hardening-bug> [22m+ p=-shared
[m[2mnixpkgs-hardening-bug> [22m+ p2=src.o
[m[2mnixpkgs-hardening-bug> [22m+ '[' -sh = -L/ ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' -shared = -L ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' -shared = -rpath ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' -shared = -dynamic-linker ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' -shared = -syslibroot ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' -shared = /LIBPATH:/ ']'
[m[2mnixpkgs-hardening-bug> [22m+ [[ -shared =~ ^/[^:]*/ ]]
[m[2mnixpkgs-hardening-bug> [22m+ '[' -shared = --sysroot ']'
[m[2mnixpkgs-hardening-bug> [22m+ rest+=("$p")
[m[2mnixpkgs-hardening-bug> [22m+ n+=1
[m[2mnixpkgs-hardening-bug> [22m+ ((  3 < 4  ))
[m[2mnixpkgs-hardening-bug> [22m+ p=src.o
[m[2mnixpkgs-hardening-bug> [22m+ p2=
[m[2mnixpkgs-hardening-bug> [22m+ '[' src = -L/ ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' src.o = -L ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' src.o = -rpath ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' src.o = -dynamic-linker ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' src.o = -syslibroot ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' src.o = /LIBPATH:/ ']'
[m[2mnixpkgs-hardening-bug> [22m+ [[ src.o =~ ^/[^:]*/ ]]
[m[2mnixpkgs-hardening-bug> [22m+ '[' src.o = --sysroot ']'
[m[2mnixpkgs-hardening-bug> [22m+ rest+=("$p")
[m[2mnixpkgs-hardening-bug> [22m+ n+=1
[m[2mnixpkgs-hardening-bug> [22m+ ((  4 < 4  ))
[m[2mnixpkgs-hardening-bug> [22m+ params=(${rest+"${rest[@]}"})
[m[2mnixpkgs-hardening-bug> [22m+ source /nix/store/p74qqyhvb8nzyaqb4d4kd3cx7wl5rmid-lld-wrapper-11.1.0/nix-support/add-hardening.sh
[m[2mnixpkgs-hardening-bug> [22m++ hardeningLDFlags=()
[m[2mnixpkgs-hardening-bug> [22m++ declare -a hardeningLDFlags
[m[2mnixpkgs-hardening-bug> [22m++ hardeningEnableMap=()
[m[2mnixpkgs-hardening-bug> [22m++ declare -A hardeningEnableMap
[m[2mnixpkgs-hardening-bug> [22m++ for flag in ${NIX_HARDENING_ENABLE_x86_64_unknown_linux_gnu-}
[m[2mnixpkgs-hardening-bug> [22m++ hardeningEnableMap["$flag"]=1
[m[2mnixpkgs-hardening-bug> [22m++ ((  0 >= 1  ))
[m[2mnixpkgs-hardening-bug> [22m++ for flag in "${!hardeningEnableMap[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ case $flag in
[m[2mnixpkgs-hardening-bug> [22m++ [[  -o /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug @/nix/store/9qr1bi41l8qm75z60485lwayx39g6q2p-responsefile src.o  =~  -shared  ]]
[m[2mnixpkgs-hardening-bug> [22m++ [[  -o /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug @/nix/store/9qr1bi41l8qm75z60485lwayx39g6q2p-responsefile src.o  =~  -static  ]]
[m[2mnixpkgs-hardening-bug> [22m++ [[  -o /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug @/nix/store/9qr1bi41l8qm75z60485lwayx39g6q2p-responsefile src.o  =~  -r  ]]
[m[2mnixpkgs-hardening-bug> [22m++ [[  -o /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug @/nix/store/9qr1bi41l8qm75z60485lwayx39g6q2p-responsefile src.o  =~  -Ur  ]]
[m[2mnixpkgs-hardening-bug> [22m++ [[  -o /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug @/nix/store/9qr1bi41l8qm75z60485lwayx39g6q2p-responsefile src.o  =~  -i  ]]
[m[2mnixpkgs-hardening-bug> [22m++ ((  0 >= 1  ))
[m[2mnixpkgs-hardening-bug> [22m++ hardeningLDFlags+=('-pie')
[m[2mnixpkgs-hardening-bug> [22m+ extraAfter=()
[m[2mnixpkgs-hardening-bug> [22m+ extraBefore=(${hardeningLDFlags[@]+"${hardeningLDFlags[@]}"})
[m[2mnixpkgs-hardening-bug> [22m+ '[' -z '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ extraAfter+=($(filterRpathFlags "$linkType" $NIX_LDFLAGS_x86_64_unknown_linux_gnu))
[m[2mnixpkgs-hardening-bug> [22m++ filterRpathFlags dynamic -rpath /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug/lib -L/nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib
[m[2mnixpkgs-hardening-bug> [22m++ local linkType=dynamic ret i
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ [[ dynamic == \s\t\a\t\i\c\-\p\i\e ]]
[m[2mnixpkgs-hardening-bug> [22m++ ret=("$@")
[m[2mnixpkgs-hardening-bug> [22m++ echo -rpath /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug/lib -L/nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib
[m[2mnixpkgs-hardening-bug> [22m+ extraBefore+=($(filterRpathFlags "$linkType" $NIX_LDFLAGS_BEFORE_x86_64_unknown_linux_gnu))
[m[2mnixpkgs-hardening-bug> [22m++ filterRpathFlags dynamic
[m[2mnixpkgs-hardening-bug> [22m++ local linkType=dynamic ret i
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ [[ dynamic == \s\t\a\t\i\c\-\p\i\e ]]
[m[2mnixpkgs-hardening-bug> [22m++ ret=("$@")
[m[2mnixpkgs-hardening-bug> [22m++ echo
[m[2mnixpkgs-hardening-bug> [22m+ [[ dynamic == dynamic ]]
[m[2mnixpkgs-hardening-bug> [22m+ [[ -n /nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib/ld-linux-x86-64.so.2 ]]
[m[2mnixpkgs-hardening-bug> [22m+ extraBefore+=("-dynamic-linker" "$NIX_DYNAMIC_LINKER_x86_64_unknown_linux_gnu")
[m[2mnixpkgs-hardening-bug> [22m+ extraAfter+=($(filterRpathFlags "$linkType" $NIX_LDFLAGS_AFTER_x86_64_unknown_linux_gnu))
[m[2mnixpkgs-hardening-bug> [22m++ filterRpathFlags dynamic
[m[2mnixpkgs-hardening-bug> [22m++ local linkType=dynamic ret i
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ [[ dynamic == \s\t\a\t\i\c\-\p\i\e ]]
[m[2mnixpkgs-hardening-bug> [22m++ ret=("$@")
[m[2mnixpkgs-hardening-bug> [22m++ echo
[m[2mnixpkgs-hardening-bug> [22m+ '[' -e /nix/store/p74qqyhvb8nzyaqb4d4kd3cx7wl5rmid-lld-wrapper-11.1.0/nix-support/add-local-ldflags-before.sh ']'
[m[2mnixpkgs-hardening-bug> [22m+ declare -a libDirs
[m[2mnixpkgs-hardening-bug> [22m+ declare -A libs
[m[2mnixpkgs-hardening-bug> [22m+ declare -i relocatable=0 link32=0
[m[2mnixpkgs-hardening-bug> [22m+ linkerOutput=a.out
[m[2mnixpkgs-hardening-bug> [22m+ '[' 0 '!=' 1 ']'
[m[2mnixpkgs-hardening-bug> [22m+ prev=
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ case "$p" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=-pie
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ case "$p" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=-dynamic-linker
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=/nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib/ld-linux-x86-64.so.2
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ case "$p" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=-o
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ case "$p" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=/nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ case "$p" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=-shared
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ case "$p" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=src.o
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ case "$p" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=-rpath
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ case "$p" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=/nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug/lib
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ case "$p" in
[m[2mnixpkgs-hardening-bug> [22m+ libDirs+=("${p:2}")
[m[2mnixpkgs-hardening-bug> [22m+ prev=-L/nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib
[m[2mnixpkgs-hardening-bug> [22m+ prev=
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=-pie
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=-dynamic-linker
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=/nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib/ld-linux-x86-64.so.2
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=-o
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ linkerOutput=/nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug
[m[2mnixpkgs-hardening-bug> [22m+ prev=/nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=-shared
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=src.o
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=-rpath
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=/nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug/lib
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=-L/nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib
[m[2mnixpkgs-hardening-bug> [22m+ [[ 0 == \1 ]]
[m[2mnixpkgs-hardening-bug> [22m+ [[ 0 != 1 ]]
[m[2mnixpkgs-hardening-bug> [22m+ [[ dynamic != static-pie ]]
[m[2mnixpkgs-hardening-bug> [22m+ declare -A rpaths
[m[2mnixpkgs-hardening-bug> [22m+ for dir in ${libDirs+"${libDirs[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ [[ /nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib =~ [/.][/.] ]]
[m[2mnixpkgs-hardening-bug> [22m+ '[' -n '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ [[ /nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib != \/\n\i\x\/\s\t\o\r\e/* ]]
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=Mcrt1.o
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=Scrt1.o
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=audit
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=crt1.o
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=crti.o
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=crtn.o
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=gconv
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=gcrt1.o
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=grcrt1.o
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=ld-linux-x86-64.so.2
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libBrokenLocale.so
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libBrokenLocale.so.1
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libanl.so
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libanl.so.1
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libc.so
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libc.so.6
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libc_malloc_debug.so
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libc_malloc_debug.so.0
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libc_nonshared.a
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libdl.so
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libdl.so.2
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libm.so
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libm.so.6
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libmemusage.so
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libmvec.so
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libmvec.so.1
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libnsl.so.1
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libnss_compat.so
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libnss_compat.so.2
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libnss_db.so
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libnss_db.so.2
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libnss_dns.so.2
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libnss_files.so.2
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libnss_hesiod.so
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libnss_hesiod.so.2
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libpcprofile.so
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libpthread.so
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libpthread.so.0
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libresolv.so
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libresolv.so.2
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=librt.so
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=librt.so.1
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libthread_db.so
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libthread_db.so.1
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libutil.so
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libutil.so.1
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=locale
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=rcrt1.o
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' -n '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' 0 = 1 ']'
[m[2mnixpkgs-hardening-bug> [22m+ ((  0 >= 1  ))
[m[2mnixpkgs-hardening-bug> [22m+ PATH=/nix/store/sprx92b3v49if4m7wi7iahclfsi4nwvn-patchelf-0.15.0/bin:/nix/store/rzhpy402dbc2kpk3xz87csnm0xiaw53b-gcc-wrapper-12.3.0/bin:/nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3
[m.0/bin:/nix/store/hhcnwljvhlg4ib1k7zc27pg23611sh64-glibc-2.37-8-bin/bin:/nix/store/c2bq8xsayc90s33fd5xbm1vh5lrmwcfq-coreutils-9.3/bin:/nix/store/3n3qgli8lzyp7ks3798h8dlbysngjwqv-binutils-wrapper-2.40/bin:/nix/stor
[me/zsvpmlddl2i5mpzm031a99xfpn410m5b-binutils-2.40/bin:/nix/store/c2bq8xsayc90s33fd5xbm1vh5lrmwcfq-coreutils-9.3/bin:/nix/store/dq11g3lzkl5bxrjy9y6x1pjxkxx6z91f-findutils-4.9.0/bin:/nix/store/xwchhp6yh1s1m1zkkzfq
[mc8dwfprlz6mi-diffutils-3.10/bin:/nix/store/n31qkcw7f4jkkl0crczd6hiyy8sdjaz5-gnused-4.9/bin:/nix/store/yw3g789y5fpmxbzgkhs4nv7xdnyklsjd-gnugrep-3.11/bin:/nix/store/l69xigsqwjhlfl45h59ih69r1ni44xli-gawk-5.2.2/bin:/n
[mix/store/61fb45v0p9rgpg8k4bmkd7wz187454f9-gnutar-1.34/bin:/nix/store/zh1g9lzd8wpgcjxcvm3y4a6dwjy50dym-gzip-1.12/bin:/nix/store/118gd5v4dr5zsmqkd4bigp3j5vhmdmn5-bzip2-1.0.8-bin/bin:/nix/store/xqgd14chbnrqyi0080kkyz
[msxwsi3hvld-gnumake-4.4.1/bin:/nix/store/51sszqz1d9kpx480scb1vllc00kxlx79-bash-5.2-p15/bin:/nix/store/sf1434s0vamnwa1ms1az7nn6z5qg5kqc-patch-2.7.6/bin:/nix/store/j9mafmdr7vmbvwznmd8axg7vgqn93m11-xz-5.4.3-bin/bin:/n
[mix/store/fqi9n7p5rrzqansqb64zf92c2g0hk0hk-file-5.44/bin
[m[2mnixpkgs-hardening-bug> [22m+ ((  0 >= 1  ))
[m[2mnixpkgs-hardening-bug> [22m+ /nix/store/2nypmpy1gj4r21hzwf85lfjcw5mk7mim-lld-11.1.0/bin/ld.lld -pie -dynamic-linker /nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib/ld-linux-x86-64.so.2 -o /nix/store/8wsan
[mkb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug -shared src.o -rpath /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug/lib -L/nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib
[m[2mnixpkgs-hardening-bug> [22mld.lld: [31merror: [39m-shared and -pie may not be used together
[m[1;31merror:[22;39m builder for '[1;35m/nix/store/l853srffmg8nxkgs8wzwf9kqsn2iimdb-nixpkgs-hardening-bug.drv[22;39m' failed with exit code 1;
[m       last 20 log lines:
[m       > + '[' '' ']'
[m       > + for path in "$dir"/*
[m       > + file=libutil.so
[m       > + '[' '' ']'
[m       > + for path in "$dir"/*
[m       > + file=libutil.so.1
[m       > + '[' '' ']'
[m       > + for path in "$dir"/*
[m       > + file=locale
[m       > + '[' '' ']'
[m       > + for path in "$dir"/*
[m       > + file=rcrt1.o
[m       > + '[' '' ']'
[m       > + '[' -n '' ']'
[m       > + '[' 0 = 1 ']'
[m       > + ((  0 >= 1  ))
[m       > + PATH=/nix/store/sprx92b3v49if4m7wi7iahclfsi4nwvn-patchelf-0.15.0/bin:/nix/store/rzhpy402dbc2kpk3xz87csnm0xiaw53b-gcc-wrapper-12.3.0/bin:/nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/bin:/nix/st
[more/hhcnwljvhlg4ib1k7zc27pg23611sh64-glibc-2.37-8-bin/bin:/nix/store/c2bq8xsayc90s33fd5xbm1vh5lrmwcfq-coreutils-9.3/bin:/nix/store/3n3qgli8lzyp7ks3798h8dlbysngjwqv-binutils-wrapper-2.40/bin:/nix/store/zsvpmlddl2i5
[mmpzm031a99xfpn410m5b-binutils-2.40/bin:/nix/store/c2bq8xsayc90s33fd5xbm1vh5lrmwcfq-coreutils-9.3/bin:/nix/store/dq11g3lzkl5bxrjy9y6x1pjxkxx6z91f-findutils-4.9.0/bin:/nix/store/xwchhp6yh1s1m1zkkzfqc8dwfprlz6mi-diff
[mutils-3.10/bin:/nix/store/n31qkcw7f4jkkl0crczd6hiyy8sdjaz5-gnused-4.9/bin:/nix/store/yw3g789y5fpmxbzgkhs4nv7xdnyklsjd-gnugrep-3.11/bin:/nix/store/l69xigsqwjhlfl45h59ih69r1ni44xli-gawk-5.2.2/bin:/nix/store/61fb45v0
[mp9rgpg8k4bmkd7wz187454f9-gnutar-1.34/bin:/nix/store/zh1g9lzd8wpgcjxcvm3y4a6dwjy50dym-gzip-1.12/bin:/nix/store/118gd5v4dr5zsmqkd4bigp3j5vhmdmn5-bzip2-1.0.8-bin/bin:/nix/store/xqgd14chbnrqyi0080kkyzsxwsi3hvld-gnumak
[me-4.4.1/bin:/nix/store/51sszqz1d9kpx480scb1vllc00kxlx79-bash-5.2-p15/bin:/nix/store/sf1434s0vamnwa1ms1az7nn6z5qg5kqc-patch-2.7.6/bin:/nix/store/j9mafmdr7vmbvwznmd8axg7vgqn93m11-xz-5.4.3-bin/bin:/nix/store/fqi9n7p5
[mrrzqansqb64zf92c2g0hk0hk-file-5.44/bin
[m       > + ((  0 >= 1  ))
[m       > + /nix/store/2nypmpy1gj4r21hzwf85lfjcw5mk7mim-lld-11.1.0/bin/ld.lld -pie -dynamic-linker /nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib/ld-linux-x86-64.so.2 -o /nix/store/8wsankb11gl54ppyq3j
[m7jrmz9aclkgy9-nixpkgs-hardening-bug -shared src.o -rpath /nix/store/8wsankb11gl54ppyq3j7jrmz9aclkgy9-nixpkgs-hardening-bug/lib -L/nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib
[m       > ld.lld: [31merror: [39m-shared and -pie may not be used together
[m       For full logs, run '[1mnix log /nix/store/l853srffmg8nxkgs8wzwf9kqsn2iimdb-nixpkgs-hardening-bug.drv[22m'.
```
output of reproducer after patchWrapper
```
[mchecking outputs of '/nix/store/xkl4gj8v0hvk9a83rkn4xi39sz5c8pv5-nixpkgs-hardening-bug.drv'...
[m[2mnixpkgs-hardening-bug> [22munpacking sources
[m[2mnixpkgs-hardening-bug> [22mpatching sources
[m[2mnixpkgs-hardening-bug> [22mupdateAutotoolsGnuConfigScriptsPhase
[m[2mnixpkgs-hardening-bug> [22mconfiguring
[m[2mnixpkgs-hardening-bug> [22mno configure script, doing nothing
[m[2mnixpkgs-hardening-bug> [22mbuilding
[m[2mnixpkgs-hardening-bug> [22m+ set -eu -o pipefail +o posix
[m[2mnixpkgs-hardening-bug> [22m+ shopt -s nullglob
[m[2mnixpkgs-hardening-bug> [22m+ ((  0 >= 7  ))
[m[2mnixpkgs-hardening-bug> [22m+ path_backup=/nix/store/sprx92b3v49if4m7wi7iahclfsi4nwvn-patchelf-0.15.0/bin:/nix/store/rzhpy402dbc2kpk3xz87csnm0xiaw53b-gcc-wrapper-12.3.0/bin:/nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-g
[mcc-12.3.0/bin:/nix/store/hhcnwljvhlg4ib1k7zc27pg23611sh64-glibc-2.37-8-bin/bin:/nix/store/c2bq8xsayc90s33fd5xbm1vh5lrmwcfq-coreutils-9.3/bin:/nix/store/3n3qgli8lzyp7ks3798h8dlbysngjwqv-binutils-wrapper-2.40/bin:/n
[mix/store/zsvpmlddl2i5mpzm031a99xfpn410m5b-binutils-2.40/bin:/nix/store/c2bq8xsayc90s33fd5xbm1vh5lrmwcfq-coreutils-9.3/bin:/nix/store/dq11g3lzkl5bxrjy9y6x1pjxkxx6z91f-findutils-4.9.0/bin:/nix/store/xwchhp6yh1s1m1zk
[mkzfqc8dwfprlz6mi-diffutils-3.10/bin:/nix/store/n31qkcw7f4jkkl0crczd6hiyy8sdjaz5-gnused-4.9/bin:/nix/store/yw3g789y5fpmxbzgkhs4nv7xdnyklsjd-gnugrep-3.11/bin:/nix/store/l69xigsqwjhlfl45h59ih69r1ni44xli-gawk-5.2.2/bi
[mn:/nix/store/61fb45v0p9rgpg8k4bmkd7wz187454f9-gnutar-1.34/bin:/nix/store/zh1g9lzd8wpgcjxcvm3y4a6dwjy50dym-gzip-1.12/bin:/nix/store/118gd5v4dr5zsmqkd4bigp3j5vhmdmn5-bzip2-1.0.8-bin/bin:/nix/store/xqgd14chbnrqyi0080
[mkkyzsxwsi3hvld-gnumake-4.4.1/bin:/nix/store/51sszqz1d9kpx480scb1vllc00kxlx79-bash-5.2-p15/bin:/nix/store/sf1434s0vamnwa1ms1az7nn6z5qg5kqc-patch-2.7.6/bin:/nix/store/j9mafmdr7vmbvwznmd8axg7vgqn93m11-xz-5.4.3-bin/bi
[mn:/nix/store/fqi9n7p5rrzqansqb64zf92c2g0hk0hk-file-5.44/bin
[m[2mnixpkgs-hardening-bug> [22m+ '[' -n /nix/store/c2bq8xsayc90s33fd5xbm1vh5lrmwcfq-coreutils-9.3 ']'
[m[2mnixpkgs-hardening-bug> [22m+ PATH=/nix/store/c2bq8xsayc90s33fd5xbm1vh5lrmwcfq-coreutils-9.3/bin
[m[2mnixpkgs-hardening-bug> [22m+ source /nix/store/cmq8nhp73lwm2bgfc29v3xfqk8lk9pmp-lld-wrapper-11.1.0/nix-support/utils.bash
[m[2mnixpkgs-hardening-bug> [22m+ '[' -z '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ source /nix/store/cmq8nhp73lwm2bgfc29v3xfqk8lk9pmp-lld-wrapper-11.1.0/nix-support/add-flags.sh
[m[2mnixpkgs-hardening-bug> [22m++ var_templates_list=(NIX_IGNORE_LD_THROUGH_GCC NIX_LDFLAGS NIX_LDFLAGS_BEFORE NIX_DYNAMIC_LINKER NIX_LDFLAGS_AFTER NIX_LDFLAGS_HARDEN NIX_HARDENING_ENABLE)
[m[2mnixpkgs-hardening-bug> [22m++ var_templates_bool=(NIX_SET_BUILD_ID NIX_DONT_SET_RPATH)
[m[2mnixpkgs-hardening-bug> [22m++ accumulateRoles
[m[2mnixpkgs-hardening-bug> [22m++ role_suffixes=()
[m[2mnixpkgs-hardening-bug> [22m++ declare -ga role_suffixes
[m[2mnixpkgs-hardening-bug> [22m++ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m++ '[' 1 ']'
[m[2mnixpkgs-hardening-bug> [22m++ role_suffixes+=('')
[m[2mnixpkgs-hardening-bug> [22m++ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m++ for var in "${var_templates_list[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarList NIX_IGNORE_LD_THROUGH_GCC ''
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarListGeneric ' ' NIX_IGNORE_LD_THROUGH_GCC ''
[m[2mnixpkgs-hardening-bug> [22m++ local 'sep= '
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ local var=NIX_IGNORE_LD_THROUGH_GCC
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ role_suffixes=('')
[m[2mnixpkgs-hardening-bug> [22m++ local -a role_suffixes
[m[2mnixpkgs-hardening-bug> [22m++ local outputVar=NIX_IGNORE_LD_THROUGH_GCC_x86_64_unknown_linux_gnu
[m[2mnixpkgs-hardening-bug> [22m++ declare -gx NIX_IGNORE_LD_THROUGH_GCC_x86_64_unknown_linux_gnu+=
[m[2mnixpkgs-hardening-bug> [22m++ for suffix in "${role_suffixes[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ local inputVar=NIX_IGNORE_LD_THROUGH_GCC
[m[2mnixpkgs-hardening-bug> [22m++ '[' -v NIX_IGNORE_LD_THROUGH_GCC ']'
[m[2mnixpkgs-hardening-bug> [22m++ for var in "${var_templates_list[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarList NIX_LDFLAGS ''
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarListGeneric ' ' NIX_LDFLAGS ''
[m[2mnixpkgs-hardening-bug> [22m++ local 'sep= '
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ local var=NIX_LDFLAGS
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ role_suffixes=('')
[m[2mnixpkgs-hardening-bug> [22m++ local -a role_suffixes
[m[2mnixpkgs-hardening-bug> [22m++ local outputVar=NIX_LDFLAGS_x86_64_unknown_linux_gnu
[m[2mnixpkgs-hardening-bug> [22m++ declare -gx NIX_LDFLAGS_x86_64_unknown_linux_gnu+=
[m[2mnixpkgs-hardening-bug> [22m++ for suffix in "${role_suffixes[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ local inputVar=NIX_LDFLAGS
[m[2mnixpkgs-hardening-bug> [22m++ '[' -v NIX_LDFLAGS ']'
[m[2mnixpkgs-hardening-bug> [22m++ export 'NIX_LDFLAGS_x86_64_unknown_linux_gnu+=-rpath /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug/lib '
[m[2mnixpkgs-hardening-bug> [22m++ NIX_LDFLAGS_x86_64_unknown_linux_gnu+='-rpath /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug/lib '
[m[2mnixpkgs-hardening-bug> [22m++ for var in "${var_templates_list[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarList NIX_LDFLAGS_BEFORE ''
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarListGeneric ' ' NIX_LDFLAGS_BEFORE ''
[m[2mnixpkgs-hardening-bug> [22m++ local 'sep= '
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ local var=NIX_LDFLAGS_BEFORE
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ role_suffixes=('')
[m[2mnixpkgs-hardening-bug> [22m++ local -a role_suffixes
[m[2mnixpkgs-hardening-bug> [22m++ local outputVar=NIX_LDFLAGS_BEFORE_x86_64_unknown_linux_gnu
[m[2mnixpkgs-hardening-bug> [22m++ declare -gx NIX_LDFLAGS_BEFORE_x86_64_unknown_linux_gnu+=
[m[2mnixpkgs-hardening-bug> [22m++ for suffix in "${role_suffixes[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ local inputVar=NIX_LDFLAGS_BEFORE
[m[2mnixpkgs-hardening-bug> [22m++ '[' -v NIX_LDFLAGS_BEFORE ']'
[m[2mnixpkgs-hardening-bug> [22m++ for var in "${var_templates_list[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarList NIX_DYNAMIC_LINKER ''
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarListGeneric ' ' NIX_DYNAMIC_LINKER ''
[m[2mnixpkgs-hardening-bug> [22m++ local 'sep= '
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ local var=NIX_DYNAMIC_LINKER
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ role_suffixes=('')
[m[2mnixpkgs-hardening-bug> [22m++ local -a role_suffixes
[m[2mnixpkgs-hardening-bug> [22m++ local outputVar=NIX_DYNAMIC_LINKER_x86_64_unknown_linux_gnu
[m[2mnixpkgs-hardening-bug> [22m++ declare -gx NIX_DYNAMIC_LINKER_x86_64_unknown_linux_gnu+=
[m[2mnixpkgs-hardening-bug> [22m++ for suffix in "${role_suffixes[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ local inputVar=NIX_DYNAMIC_LINKER
[m[2mnixpkgs-hardening-bug> [22m++ '[' -v NIX_DYNAMIC_LINKER ']'
[m[2mnixpkgs-hardening-bug> [22m++ for var in "${var_templates_list[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarList NIX_LDFLAGS_AFTER ''
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarListGeneric ' ' NIX_LDFLAGS_AFTER ''
[m[2mnixpkgs-hardening-bug> [22m++ local 'sep= '
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ local var=NIX_LDFLAGS_AFTER
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ role_suffixes=('')
[m[2mnixpkgs-hardening-bug> [22m++ local -a role_suffixes
[m[2mnixpkgs-hardening-bug> [22m++ local outputVar=NIX_LDFLAGS_AFTER_x86_64_unknown_linux_gnu
[m[2mnixpkgs-hardening-bug> [22m++ declare -gx NIX_LDFLAGS_AFTER_x86_64_unknown_linux_gnu+=
[m[2mnixpkgs-hardening-bug> [22m++ for suffix in "${role_suffixes[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ local inputVar=NIX_LDFLAGS_AFTER
[m[2mnixpkgs-hardening-bug> [22m++ '[' -v NIX_LDFLAGS_AFTER ']'
[m[2mnixpkgs-hardening-bug> [22m++ for var in "${var_templates_list[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarList NIX_LDFLAGS_HARDEN ''
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarListGeneric ' ' NIX_LDFLAGS_HARDEN ''
[m[2mnixpkgs-hardening-bug> [22m++ local 'sep= '
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ local var=NIX_LDFLAGS_HARDEN
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ role_suffixes=('')
[m[2mnixpkgs-hardening-bug> [22m++ local -a role_suffixes
[m[2mnixpkgs-hardening-bug> [22m++ local outputVar=NIX_LDFLAGS_HARDEN_x86_64_unknown_linux_gnu
[m[2mnixpkgs-hardening-bug> [22m++ declare -gx NIX_LDFLAGS_HARDEN_x86_64_unknown_linux_gnu+=
[m[2mnixpkgs-hardening-bug> [22m++ for suffix in "${role_suffixes[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ local inputVar=NIX_LDFLAGS_HARDEN
[m[2mnixpkgs-hardening-bug> [22m++ '[' -v NIX_LDFLAGS_HARDEN ']'
[m[2mnixpkgs-hardening-bug> [22m++ for var in "${var_templates_list[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarList NIX_HARDENING_ENABLE ''
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarListGeneric ' ' NIX_HARDENING_ENABLE ''
[m[2mnixpkgs-hardening-bug> [22m++ local 'sep= '
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ local var=NIX_HARDENING_ENABLE
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ role_suffixes=('')
[m[2mnixpkgs-hardening-bug> [22m++ local -a role_suffixes
[m[2mnixpkgs-hardening-bug> [22m++ local outputVar=NIX_HARDENING_ENABLE_x86_64_unknown_linux_gnu
[m[2mnixpkgs-hardening-bug> [22m++ declare -gx NIX_HARDENING_ENABLE_x86_64_unknown_linux_gnu+=
[m[2mnixpkgs-hardening-bug> [22m++ for suffix in "${role_suffixes[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ local inputVar=NIX_HARDENING_ENABLE
[m[2mnixpkgs-hardening-bug> [22m++ '[' -v NIX_HARDENING_ENABLE ']'
[m[2mnixpkgs-hardening-bug> [22m++ export NIX_HARDENING_ENABLE_x86_64_unknown_linux_gnu+=pie
[m[2mnixpkgs-hardening-bug> [22m++ NIX_HARDENING_ENABLE_x86_64_unknown_linux_gnu+=pie
[m[2mnixpkgs-hardening-bug> [22m++ for var in "${var_templates_bool[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarBool NIX_SET_BUILD_ID ''
[m[2mnixpkgs-hardening-bug> [22m++ local var=NIX_SET_BUILD_ID
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ role_suffixes=('')
[m[2mnixpkgs-hardening-bug> [22m++ local -a role_suffixes
[m[2mnixpkgs-hardening-bug> [22m++ local outputVar=NIX_SET_BUILD_ID_x86_64_unknown_linux_gnu
[m[2mnixpkgs-hardening-bug> [22m++ declare -gxi NIX_SET_BUILD_ID_x86_64_unknown_linux_gnu+=0
[m[2mnixpkgs-hardening-bug> [22m++ for suffix in "${role_suffixes[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ local inputVar=NIX_SET_BUILD_ID
[m[2mnixpkgs-hardening-bug> [22m++ '[' -v NIX_SET_BUILD_ID ']'
[m[2mnixpkgs-hardening-bug> [22m++ for var in "${var_templates_bool[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ mangleVarBool NIX_DONT_SET_RPATH ''
[m[2mnixpkgs-hardening-bug> [22m++ local var=NIX_DONT_SET_RPATH
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ role_suffixes=('')
[m[2mnixpkgs-hardening-bug> [22m++ local -a role_suffixes
[m[2mnixpkgs-hardening-bug> [22m++ local outputVar=NIX_DONT_SET_RPATH_x86_64_unknown_linux_gnu
[m[2mnixpkgs-hardening-bug> [22m++ declare -gxi NIX_DONT_SET_RPATH_x86_64_unknown_linux_gnu+=0
[m[2mnixpkgs-hardening-bug> [22m++ for suffix in "${role_suffixes[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ local inputVar=NIX_DONT_SET_RPATH
[m[2mnixpkgs-hardening-bug> [22m++ '[' -v NIX_DONT_SET_RPATH ']'
[m[2mnixpkgs-hardening-bug> [22m++ '[' -e /nix/store/cmq8nhp73lwm2bgfc29v3xfqk8lk9pmp-lld-wrapper-11.1.0/nix-support/libc-ldflags ']'
[m[2mnixpkgs-hardening-bug> [22m++ NIX_LDFLAGS_x86_64_unknown_linux_gnu+=' -L/nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib '
[m[2mnixpkgs-hardening-bug> [22m++ '[' -z '' ']'
[m[2mnixpkgs-hardening-bug> [22m++ '[' -e /nix/store/cmq8nhp73lwm2bgfc29v3xfqk8lk9pmp-lld-wrapper-11.1.0/nix-support/ld-set-dynamic-linker ']'
[m[2mnixpkgs-hardening-bug> [22m++ NIX_DYNAMIC_LINKER_x86_64_unknown_linux_gnu=/nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib/ld-linux-x86-64.so.2
[m[2mnixpkgs-hardening-bug> [22m++ '[' -e /nix/store/cmq8nhp73lwm2bgfc29v3xfqk8lk9pmp-lld-wrapper-11.1.0/nix-support/libc-ldflags-before ']'
[m[2mnixpkgs-hardening-bug> [22m++ export NIX_BINTOOLS_WRAPPER_FLAGS_SET_x86_64_unknown_linux_gnu=1
[m[2mnixpkgs-hardening-bug> [22m++ NIX_BINTOOLS_WRAPPER_FLAGS_SET_x86_64_unknown_linux_gnu=1
[m[2mnixpkgs-hardening-bug> [22m+ expandResponseParams -o /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug @/nix/store/9qr1bi41l8qm75z60485lwayx39g6q2p-responsefile src.o
[m[2mnixpkgs-hardening-bug> [22m+ params=('-o' '/nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug' '@/nix/store/9qr1bi41l8qm75z60485lwayx39g6q2p-responsefile' 'src.o')
[m[2mnixpkgs-hardening-bug> [22m+ declare -ga params
[m[2mnixpkgs-hardening-bug> [22m+ local arg
[m[2mnixpkgs-hardening-bug> [22m+ for arg in "$@"
[m[2mnixpkgs-hardening-bug> [22m+ [[ -o == @* ]]
[m[2mnixpkgs-hardening-bug> [22m+ for arg in "$@"
[m[2mnixpkgs-hardening-bug> [22m+ [[ /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug == @* ]]
[m[2mnixpkgs-hardening-bug> [22m+ for arg in "$@"
[m[2mnixpkgs-hardening-bug> [22m+ [[ @/nix/store/9qr1bi41l8qm75z60485lwayx39g6q2p-responsefile == @* ]]
[m[2mnixpkgs-hardening-bug> [22m+ '[' -x /nix/store/g5ykqf2b1xc4qpwqdsbbpi9hfd7apzza-expand-response-params/bin/expand-response-params ']'
[m[2mnixpkgs-hardening-bug> [22m+ readarray -d '' params
[m[2mnixpkgs-hardening-bug> [22m++ /nix/store/g5ykqf2b1xc4qpwqdsbbpi9hfd7apzza-expand-response-params/bin/expand-response-params -o /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug @/nix/store/9qr1bi41l8qm
[m75z60485lwayx39g6q2p-responsefile src.o
[m[2mnixpkgs-hardening-bug> [22m+ return 0
[m[2mnixpkgs-hardening-bug> [22m+ [[ -n '' ]]
[m[2mnixpkgs-hardening-bug> [22m++ checkLinkType -o /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug -shared src.o
[m[2mnixpkgs-hardening-bug> [22m++ local arg
[m[2mnixpkgs-hardening-bug> [22m++ type=dynamic
[m[2mnixpkgs-hardening-bug> [22m++ for arg in "$@"
[m[2mnixpkgs-hardening-bug> [22m++ [[ -o = -static ]]
[m[2mnixpkgs-hardening-bug> [22m++ [[ -o = -static-pie ]]
[m[2mnixpkgs-hardening-bug> [22m++ for arg in "$@"
[m[2mnixpkgs-hardening-bug> [22m++ [[ /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug = -static ]]
[m[2mnixpkgs-hardening-bug> [22m++ [[ /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug = -static-pie ]]
[m[2mnixpkgs-hardening-bug> [22m++ for arg in "$@"
[m[2mnixpkgs-hardening-bug> [22m++ [[ -shared = -static ]]
[m[2mnixpkgs-hardening-bug> [22m++ [[ -shared = -static-pie ]]
[m[2mnixpkgs-hardening-bug> [22m++ for arg in "$@"
[m[2mnixpkgs-hardening-bug> [22m++ [[ src.o = -static ]]
[m[2mnixpkgs-hardening-bug> [22m++ [[ src.o = -static-pie ]]
[m[2mnixpkgs-hardening-bug> [22m++ echo dynamic
[m[2mnixpkgs-hardening-bug> [22m+ linkType=dynamic
[m[2mnixpkgs-hardening-bug> [22m+ [[ 1 = 1 ]]
[m[2mnixpkgs-hardening-bug> [22m+ [[ -n /nix/store ]]
[m[2mnixpkgs-hardening-bug> [22m+ [[ -z '' ]]
[m[2mnixpkgs-hardening-bug> [22m+ rest=()
[m[2mnixpkgs-hardening-bug> [22m+ nParams=4
[m[2mnixpkgs-hardening-bug> [22m+ declare -i n=0
[m[2mnixpkgs-hardening-bug> [22m+ ((  0 < 4  ))
[m[2mnixpkgs-hardening-bug> [22m+ p=-o
[m[2mnixpkgs-hardening-bug> [22m+ p2=/nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug
[m[2mnixpkgs-hardening-bug> [22m+ '[' -o = -L/ ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' -o = -L ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' -o = -rpath ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' -o = -dynamic-linker ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' -o = -syslibroot ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' -o = /LIBPATH:/ ']'
[m[2mnixpkgs-hardening-bug> [22m+ [[ -o =~ ^/[^:]*/ ]]
[m[2mnixpkgs-hardening-bug> [22m+ '[' -o = --sysroot ']'
[m[2mnixpkgs-hardening-bug> [22m+ rest+=("$p")
[m[2mnixpkgs-hardening-bug> [22m+ n+=1
[m[2mnixpkgs-hardening-bug> [22m+ ((  1 < 4  ))
[m[2mnixpkgs-hardening-bug> [22m+ p=/nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug
[m[2mnixpkgs-hardening-bug> [22m+ p2=-shared
[m[2mnixpkgs-hardening-bug> [22m+ '[' /ni = -L/ ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug = -L ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug = -rpath ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug = -dynamic-linker ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug = -syslibroot ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' /nix/store = /LIBPATH:/ ']'
[m[2mnixpkgs-hardening-bug> [22m+ [[ /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug =~ ^/[^:]*/ ]]
[m[2mnixpkgs-hardening-bug> [22m+ badPath /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug
[m[2mnixpkgs-hardening-bug> [22m+ local p=/nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug
[m[2mnixpkgs-hardening-bug> [22m+ '[' / '!=' / ']'
[m[2mnixpkgs-hardening-bug> [22m+ test /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug '!=' /dev/null -a /1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug = /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp
[m14-nixpkgs-hardening-bug -a /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug = /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug -a /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixp
[mkgs-hardening-bug = /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug -a /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug = /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hard
[mening-bug -a /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug = /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug -a /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-b
[mug = /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug -a /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug = /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug
[m[2mnixpkgs-hardening-bug> [22m+ '[' /nix/stor = --sysroot ']'
[m[2mnixpkgs-hardening-bug> [22m+ rest+=("$p")
[m[2mnixpkgs-hardening-bug> [22m+ n+=1
[m[2mnixpkgs-hardening-bug> [22m+ ((  2 < 4  ))
[m[2mnixpkgs-hardening-bug> [22m+ p=-shared
[m[2mnixpkgs-hardening-bug> [22m+ p2=src.o
[m[2mnixpkgs-hardening-bug> [22m+ '[' -sh = -L/ ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' -shared = -L ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' -shared = -rpath ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' -shared = -dynamic-linker ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' -shared = -syslibroot ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' -shared = /LIBPATH:/ ']'
[m[2mnixpkgs-hardening-bug> [22m+ [[ -shared =~ ^/[^:]*/ ]]
[m[2mnixpkgs-hardening-bug> [22m+ '[' -shared = --sysroot ']'
[m[2mnixpkgs-hardening-bug> [22m+ rest+=("$p")
[m[2mnixpkgs-hardening-bug> [22m+ n+=1
[m[2mnixpkgs-hardening-bug> [22m+ ((  3 < 4  ))
[m[2mnixpkgs-hardening-bug> [22m+ p=src.o
[m[2mnixpkgs-hardening-bug> [22m+ p2=
[m[2mnixpkgs-hardening-bug> [22m+ '[' src = -L/ ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' src.o = -L ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' src.o = -rpath ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' src.o = -dynamic-linker ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' src.o = -syslibroot ']'
[m[2mnixpkgs-hardening-bug> [22m+ '[' src.o = /LIBPATH:/ ']'
[m[2mnixpkgs-hardening-bug> [22m+ [[ src.o =~ ^/[^:]*/ ]]
[m[2mnixpkgs-hardening-bug> [22m+ '[' src.o = --sysroot ']'
[m[2mnixpkgs-hardening-bug> [22m+ rest+=("$p")
[m[2mnixpkgs-hardening-bug> [22m+ n+=1
[m[2mnixpkgs-hardening-bug> [22m+ ((  4 < 4  ))
[m[2mnixpkgs-hardening-bug> [22m+ params=(${rest+"${rest[@]}"})
[m[2mnixpkgs-hardening-bug> [22m+ source /nix/store/cmq8nhp73lwm2bgfc29v3xfqk8lk9pmp-lld-wrapper-11.1.0/nix-support/add-hardening.sh
[m[2mnixpkgs-hardening-bug> [22m++ hardeningLDFlags=()
[m[2mnixpkgs-hardening-bug> [22m++ declare -a hardeningLDFlags
[m[2mnixpkgs-hardening-bug> [22m++ hardeningEnableMap=()
[m[2mnixpkgs-hardening-bug> [22m++ declare -A hardeningEnableMap
[m[2mnixpkgs-hardening-bug> [22m++ for flag in ${NIX_HARDENING_ENABLE_x86_64_unknown_linux_gnu-}
[m[2mnixpkgs-hardening-bug> [22m++ hardeningEnableMap["$flag"]=1
[m[2mnixpkgs-hardening-bug> [22m++ ((  0 >= 1  ))
[m[2mnixpkgs-hardening-bug> [22m++ for flag in "${!hardeningEnableMap[@]}"
[m[2mnixpkgs-hardening-bug> [22m++ case $flag in
[m[2mnixpkgs-hardening-bug> [22m++ [[  -o /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug -shared src.o  =~  -shared  ]]
[m[2mnixpkgs-hardening-bug> [22m+ extraAfter=()
[m[2mnixpkgs-hardening-bug> [22m+ extraBefore=(${hardeningLDFlags[@]+"${hardeningLDFlags[@]}"})
[m[2mnixpkgs-hardening-bug> [22m+ '[' -z '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ extraAfter+=($(filterRpathFlags "$linkType" $NIX_LDFLAGS_x86_64_unknown_linux_gnu))
[m[2mnixpkgs-hardening-bug> [22m++ filterRpathFlags dynamic -rpath /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug/lib -L/nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib
[m[2mnixpkgs-hardening-bug> [22m++ local linkType=dynamic ret i
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ [[ dynamic == \s\t\a\t\i\c\-\p\i\e ]]
[m[2mnixpkgs-hardening-bug> [22m++ ret=("$@")
[m[2mnixpkgs-hardening-bug> [22m++ echo -rpath /nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug/lib -L/nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib
[m[2mnixpkgs-hardening-bug> [22m+ extraBefore+=($(filterRpathFlags "$linkType" $NIX_LDFLAGS_BEFORE_x86_64_unknown_linux_gnu))
[m[2mnixpkgs-hardening-bug> [22m++ filterRpathFlags dynamic
[m[2mnixpkgs-hardening-bug> [22m++ local linkType=dynamic ret i
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ [[ dynamic == \s\t\a\t\i\c\-\p\i\e ]]
[m[2mnixpkgs-hardening-bug> [22m++ ret=("$@")
[m[2mnixpkgs-hardening-bug> [22m++ echo
[m[2mnixpkgs-hardening-bug> [22m+ [[ dynamic == dynamic ]]
[m[2mnixpkgs-hardening-bug> [22m+ [[ -n /nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib/ld-linux-x86-64.so.2 ]]
[m[2mnixpkgs-hardening-bug> [22m+ extraBefore+=("-dynamic-linker" "$NIX_DYNAMIC_LINKER_x86_64_unknown_linux_gnu")
[m[2mnixpkgs-hardening-bug> [22m+ extraAfter+=($(filterRpathFlags "$linkType" $NIX_LDFLAGS_AFTER_x86_64_unknown_linux_gnu))
[m[2mnixpkgs-hardening-bug> [22m++ filterRpathFlags dynamic
[m[2mnixpkgs-hardening-bug> [22m++ local linkType=dynamic ret i
[m[2mnixpkgs-hardening-bug> [22m++ shift
[m[2mnixpkgs-hardening-bug> [22m++ [[ dynamic == \s\t\a\t\i\c\-\p\i\e ]]
[m[2mnixpkgs-hardening-bug> [22m++ ret=("$@")
[m[2mnixpkgs-hardening-bug> [22m++ echo
[m[2mnixpkgs-hardening-bug> [22m+ '[' -e /nix/store/cmq8nhp73lwm2bgfc29v3xfqk8lk9pmp-lld-wrapper-11.1.0/nix-support/add-local-ldflags-before.sh ']'
[m[2mnixpkgs-hardening-bug> [22m+ declare -a libDirs
[m[2mnixpkgs-hardening-bug> [22m+ declare -A libs
[m[2mnixpkgs-hardening-bug> [22m+ declare -i relocatable=0 link32=0
[m[2mnixpkgs-hardening-bug> [22m+ linkerOutput=a.out
[m[2mnixpkgs-hardening-bug> [22m+ '[' 0 '!=' 1 ']'
[m[2mnixpkgs-hardening-bug> [22m+ prev=
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ case "$p" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=-dynamic-linker
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=/nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib/ld-linux-x86-64.so.2
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ case "$p" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=-o
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ case "$p" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=/nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ case "$p" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=-shared
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ case "$p" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=src.o
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ case "$p" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=-rpath
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ case "$p" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=/nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug/lib
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ case "$p" in
[m[2mnixpkgs-hardening-bug> [22m+ libDirs+=("${p:2}")
[m[2mnixpkgs-hardening-bug> [22m+ prev=-L/nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib
[m[2mnixpkgs-hardening-bug> [22m+ prev=
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=-dynamic-linker
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=/nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib/ld-linux-x86-64.so.2
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=-o
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ linkerOutput=/nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug
[m[2mnixpkgs-hardening-bug> [22m+ prev=/nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=-shared
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=src.o
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=-rpath
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=/nix/store/1ipgp1s1mf0x2chbbn27xql5wz21vp14-nixpkgs-hardening-bug/lib
[m[2mnixpkgs-hardening-bug> [22m+ for p in ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ case "$prev" in
[m[2mnixpkgs-hardening-bug> [22m+ prev=-L/nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib
[m[2mnixpkgs-hardening-bug> [22m+ [[ 0 == \1 ]]
[m[2mnixpkgs-hardening-bug> [22m+ [[ 0 != 1 ]]
[m[2mnixpkgs-hardening-bug> [22m+ [[ dynamic != static-pie ]]
[m[2mnixpkgs-hardening-bug> [22m+ declare -A rpaths
[m[2mnixpkgs-hardening-bug> [22m+ for dir in ${libDirs+"${libDirs[@]}"}
[m[2mnixpkgs-hardening-bug> [22m+ [[ /nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib =~ [/.][/.] ]]
[m[2mnixpkgs-hardening-bug> [22m+ '[' -n '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ [[ /nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib != \/\n\i\x\/\s\t\o\r\e/* ]]
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=Mcrt1.o
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=Scrt1.o
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=audit
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=crt1.o
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=crti.o
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=crtn.o
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=gconv
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=gcrt1.o
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=grcrt1.o
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=ld-linux-x86-64.so.2
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libBrokenLocale.so
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libBrokenLocale.so.1
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libanl.so
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libanl.so.1
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mnixpkgs-hardening-bug> [22m+ for path in "$dir"/*
[m[2mnixpkgs-hardening-bug> [22m+ file=libc.so
[m[2mnixpkgs-hardening-bug> [22m+ '[' '' ']'
[m[2mn
```

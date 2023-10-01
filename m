From: "michimussato" <michimussato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mongodb-4_4
Date: Sun, 01 Oct 2023 22:53:09 +0000
Message-ID: <258489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258489
X-GitHub-Login: michimussato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *mongodb-4_4*

### Build log
```console
[...]
src/mongo/util/aligned.h:205:85: warning: use of ‘std::hardware_destructive_interference_size’ [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Winterference-size-Winterference-size8;;]
Generating library build/nixos/mongo/db/repl/libtopology_coordinator.a
Skipping ranlib for thin archive build/nixos/mongo/db/repl/libtopology_coordinator.a
Compiling build/nixos/mongo/db/repl/oplog_batcher.o
In file included from src/mongo/db/catalog/util/partitioned.h:43,
                 from src/mongo/db/query/plan_cache.h:32,
                 from src/mongo/db/query/classic_plan_cache.h:36,
                 from src/mongo/db/query/plan_explainer.h:33,
                 from src/mongo/db/query/plan_executor.h:37,
                 from src/mongo/db/clientcursor.h:42,
                 from src/mongo/db/query/cursor_response.h:36,
                 from build/nixos/mongo/s/query/async_results_merger_params_gen.h:25,
                 from src/mongo/db/pipeline/pipeline.h:48,
                 from src/mongo/db/pipeline/plan_executor_pipeline.h:35,
                 from src/mongo/db/pipeline/aggregation_request_helper.h:41,
                 from src/mongo/s/client/shard.h:39,
                 from src/mongo/db/s/config/sharding_catalog_manager.h:46,
                 from src/mongo/db/s/shardsvr_abort_reshard_collection_command.cpp:37:
src/mongo/util/aligned.h:170:88: warning: use of ‘std::hardware_destructive_interference_size’ [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Winterference-size-Winterference-size8;;]
  170 |             aligned_detail::roundUpByStep<stdx::hardware_destructive_interference_size>(sizeof(T))>;
      |             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~
src/mongo/util/aligned.h:170:88: note: its value can vary between compiler versions or with different ‘-mtune’ or ‘-mcpu’ flags
src/mongo/util/aligned.h:170:88: note: if this use is part of a public ABI, change it to instead use a constant variable you define
src/mongo/util/aligned.h:170:88: note: the default value for the current CPU tuning is 64 bytes
src/mongo/util/aligned.h:170:88: note: you can stabilize this value with ‘--param hardware_destructive_interference_size=64’, or disable this warning with ‘-Wno-interference-size’
src/mongo/util/aligned.h:170:99: warning: use of ‘std::hardware_destructive_interference_size’ [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Winterference-size-Winterference-size8;;]
  170 |             aligned_detail::roundUpByStep<stdx::hardware_destructive_interference_size>(sizeof(T))>;
      |                                                                                                   ^
src/mongo/util/aligned.h:205:85: warning: use of ‘std::hardware_destructive_interference_size’ [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Winterference-size-Winterference-size8;;]
  205 |                                        stdx::hardware_constructive_interference_size>;
      |                                                                                     ^
src/mongo/util/aligned.h:205:85: warning: use of ‘std::hardware_destructive_interference_size’ [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Winterference-size-Winterference-size8;;]
/nix/store/lcf37pgp3rgww67v9x2990hbfwx96c1w-gcc-wrapper-12.2.0/bin/ld.gold: line 269: 11412 Killed
```
and then the process dies.
Next try (full output available if needed):
```console
[...]
In file included from src/mongo/db/catalog/util/partitioned.h:43,
                 from src/mongo/db/query/plan_cache.h:32,
                 from src/mongo/db/query/classic_plan_cache.h:36,
                 from src/mongo/db/query/plan_explainer.h:33,
                 from src/mongo/db/query/plan_executor.h:37,
                 from src/mongo/db/clientcursor.h:42,
                 from src/mongo/db/query/cursor_response.h:36,
                 from build/nixos/mongo/s/query/async_results_merger_params_gen.h:25,
                 from src/mongo/db/pipeline/pipeline.h:48,
                 from src/mongo/db/pipeline/plan_executor_pipeline.h:35,
                 from src/mongo/db/pipeline/aggregation_request_helper.h:41,
                 from build/nixos/mongo/db/pipeline/aggregate_command_gen.h:27,
                 from src/mongo/db/auth/authorization_checks.h:39,
                 from src/mongo/db/commands/getmore_cmd.cpp:42:
src/mongo/util/aligned.h:170:88: warning: use of ‘std::hardware_destructive_interference_size’ [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Winterference-size-Winterference-size8;;]
  170 |             aligned_detail::roundUpByStep<stdx::hardware_destructive_interference_size>(sizeof(T))>;
      |             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~
src/mongo/util/aligned.h:170:88: note: its value can vary between compiler versions or with different ‘-mtune’ or ‘-mcpu’ flags
src/mongo/util/aligned.h:170:88: note: if this use is part of a public ABI, change it to instead use a constant variable you define
src/mongo/util/aligned.h:170:88: note: the default value for the current CPU tuning is 64 bytes
src/mongo/util/aligned.h:170:88: note: you can stabilize this value with ‘--param hardware_destructive_interference_size=64’, or disable this warning with ‘-Wno-interference-size’
src/mongo/util/aligned.h:170:99: warning: use of ‘std::hardware_destructive_interference_size’ [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Winterference-size-Winterference-size8;;]
  170 |             aligned_detail::roundUpByStep<stdx::hardware_destructive_interference_size>(sizeof(T))>;
      |                                                                                                   ^
src/mongo/util/aligned.h:205:85: warning: use of ‘std::hardware_destructive_interference_size’ [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Winterference-size-Winterference-size8;;]
  205 |                                        stdx::hardware_constructive_interference_size>;
      |                                                                                     ^
src/mongo/util/aligned.h:205:85: warning: use of ‘std::hardware_destructive_interference_size’ [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Winterference-size-Winterference-size8;;]
In file included from src/mongo/db/catalog/util/partitioned.h:43,
                 from src/mongo/db/query/plan_cache.h:32,
                 from src/mongo/db/query/classic_plan_cache.h:36,
                 from src/mongo/db/query/plan_explainer.h:33,
                 from src/mongo/db/query/plan_executor.h:37,
                 from src/mongo/db/catalog/collection.h:49,
                 from src/mongo/db/catalog_raii.h:33,
                 from src/mongo/db/s/shardsvr_drop_collection_participant_command.cpp:35:
src/mongo/util/aligned.h:170:88: warning: use of ‘std::hardware_destructive_interference_size’ [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Winterference-size-Winterference-size8;;]
  170 |             aligned_detail::roundUpByStep<stdx::hardware_destructive_interference_size>(sizeof(T))>;
      |             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~
src/mongo/util/aligned.h:170:88: note: its value can vary between compiler versions or with different ‘-mtune’ or ‘-mcpu’ flags
src/mongo/util/aligned.h:170:88: note: if this use is part of a public ABI, change it to instead use a constant variable you define
src/mongo/util/aligned.h:170:88: note: the default value for the current CPU tuning is 64 bytes
src/mongo/util/aligned.h:170:88: note: you can stabilize this value with ‘--param hardware_destructive_interference_size=64’, or disable this warning with ‘-Wno-interference-size’
src/mongo/util/aligned.h:170:99: warning: use of ‘std::hardware_destructive_interference_size’ [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Winterference-size-Winterference-size8;;]
  170 |             aligned_detail::roundUpByStep<stdx::hardware_destructive_interference_size>(sizeof(T))>;
      |                                                                                                   ^
src/mongo/util/aligned.h:205:85: warning: use of ‘std::hardware_destructive_interference_size’ [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Winterference-size-Winterference-size8;;]
  205 |                                        stdx::hardware_constructive_interference_size>;
      |                                                                                     ^
src/mongo/util/aligned.h:205:85: warning: use of ‘std::hardware_destructive_interference_size’ [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Winterference-size-Winterference-size8;;]
```
### Additional context

I'm running NixOS in a Virtualbox VM. Nothing special to add from my side unfortunately. I am not yet very familiar with building/compiling software yet so the problem can easily be on my side. The reason to choose *mongodb-4_4* is outlined here: https://docs.thinkboxsoftware.com/products/deadline/10.3/1_User%20Manual/manual/install-db-repo-manual-db-install.html#install-manual-db-ref-label

In case of resources:
```console
[nix-shell:~]$ neofetch 
          ▗▄▄▄       ▗▄▄▄▄    ▄▄▄▖            michael@nixos 
          ▜███▙       ▜███▙  ▟███▛            ------------- 
           ▜███▙       ▜███▙▟███▛             OS: NixOS 23.05.3242.da5adce0ffaf (Stoat) x86_64 
            ▜███▙       ▜██████▛              Host: Oracle Corporation VirtualBox 
     ▟█████████████████▙ ▜████▛     ▟▙        Kernel: 6.1.51 
    ▟███████████████████▙ ▜███▙    ▟██▙       Uptime: 12 hours, 5 mins 
           ▄▄▄▄▖           ▜███▙  ▟███▛       Packages: 1373 (nix-system), 268 (nix-user), 30 (nix-default) 
          ▟███▛             ▜██▛ ▟███▛        Shell: bash 5.2.15 
         ▟███▛               ▜▛ ▟███▛         Resolution: 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 2532x967 
▟███████████▛                  ▟██████████▙   Terminal: /dev/pts/4 
▜██████████▛                  ▟███████████▛   CPU: 11th Gen Intel i7-1195G7 (8) @ 2.918GHz 
      ▟███▛ ▟▙               ▟███▛            GPU: VMware SVGA II Adapter 
     ▟███▛ ▟██▙             ▟███▛             Memory: 7000MiB / 10746MiB 
    ▟███▛  ▜███▙           ▝▀▀▀▀
    ▜██▛    ▜███▙ ▜██████████████████▛                                
     ▜▛     ▟████▙ ▜████████████████▛                                 
           ▟██████▙       ▜███▙
          ▟███▛▜███▙       ▜███▙
         ▟███▛  ▜███▙       ▜███▙
         ▝▀▀▀    ▀▀▀▀▘       ▀▀▀▘

```
### Notify maintainers

@bluescreen303
@offline
@cstrahan

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.51, NixOS, 23.05 (Stoat), 23.05.3242.da5adce0ffaf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258489

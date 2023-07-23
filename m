From: "juliusrickert" <juliusrickert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clickhouse: errors while starting up on aarch64
Date: Sun, 23 Jul 2023 12:14:50 +0000
Message-ID: <245024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245024
X-GitHub-Login: juliusrickert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

ClickHouse doesn't start up on NixOS-based Hetzer Cloud aarch64 server (CAX11).

Error: `DB::Exception: Cannot find target triple aarch64-unknown-linux-gnu error: Unable to find target for this triple (no targets are registered). (CANNOT_COMPILE_CODE)`
Stuck in crash loop within the same process (see logs below).

### Steps To Reproduce

Steps to reproduce the behavior:

1. Set `services.clickhouse.enable = true;`
2. Run `nixos-rebuild switch`

### Expected behavior

ClickHouse starts up.

### Log extracts

`journalctl -eu clickhouse-server.service`
```
Jul 23 00:31:58 hostname clickhouse-server[151715]: 2023.07.23 00:31:58.477839 [ 151928 ] {} <Error> void DB::MergeTreeBackgroundExecutor<DB::DynamicRuntimeQueue>::routine(DB::TaskRuntimeDataPtr) [Queue = DB::DynamicRuntimeQueue]: Code: 263. DB::Exception: Cannot find target triple aarch64-unknown-linux-gnu error: Unable to find target for this triple (no targets are registered). (CANNOT_COMPILE_CODE), Stack trace (when copying this message, always include the lines below):
Jul 23 00:31:58 hostname clickhouse-server[151715]: 0. Poco::Exception::Exception(String const&, int) @ 0x12abe5e0 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 1. DB::Exception::Exception(DB::Exception::MessageMasked&&, int, bool) @ 0xb1438d4 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 2. DB::Exception::Exception<String&, String&>(int, FormatStringHelperImpl<std::type_identity<String&>::type, std::type_identity<String&>::type>, String&, String&) @ 0xa521a1c in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 3. DB::CHJIT::getTargetMachine() @ 0xf83bdb0 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 4. DB::CHJIT::CHJIT() @ 0xf83b5f0 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 5. DB::compileSortDescriptionIfNeeded(DB::SortDescription&, std::vector<std::shared_ptr<DB::IDataType const>, std::allocator<std::shared_ptr<DB::IDataType const>>> const&, bool) @ 0x104cc430 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 6. DB::MergingSortedAlgorithm::MergingSortedAlgorithm(DB::Block, unsigned long, DB::SortDescription const&, unsigned long, DB::SortingQueueStrategy, unsigned long, DB::WriteBuffer*, bool) @ 0x1026411c in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 7. DB::IMergingTransform<DB::MergingSortedAlgorithm>::IMergingTransform<DB::Block const&, unsigned long&, DB::SortDescription const&, unsigned long&, DB::SortingQueueStrategy&, unsigned long&, DB::WriteBuffer*&, bool&>(unsigned long, DB::Block const&, DB::Block const&, bool, unsigned long, bool, DB::Block const&, unsigned long&, DB::SortDescription const&, unsigned long&, DB::SortingQueueStrategy&, unsigned long&, DB::WriteBuffer*&, bool&) @ 0x10252118 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 8. DB::MergingSortedTransform::MergingSortedTransform(DB::Block const&, unsigned long, DB::SortDescription const&, unsigned long, DB::SortingQueueStrategy, unsigned long, bool, DB::WriteBuffer*, bool, bool, bool) @ 0x10251868 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 9. DB::MergeTask::ExecuteAndFinalizeHorizontalPart::createMergedStream() @ 0xfd9df80 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 10. DB::MergeTask::ExecuteAndFinalizeHorizontalPart::prepare() @ 0xfd9c178 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 11. bool std::__function::__policy_invoker<bool ()>::__call_impl<std::__function::__default_alloc_func<DB::MergeTask::ExecuteAndFinalizeHorizontalPart::subtasks::'lambda'(), bool ()>>(std::__function::__policy_storage const*) @ 0xfda72f0 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 12. DB::MergeTask::ExecuteAndFinalizeHorizontalPart::execute() @ 0xfd9f3dc in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 13. DB::MergeTask::execute() @ 0xfda24c0 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 14. DB::MergePlainMergeTreeTask::executeStep() @ 0x10dd7544 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 15. DB::MergeTreeBackgroundExecutor<DB::DynamicRuntimeQueue>::routine(std::shared_ptr<DB::TaskRuntimeData>) @ 0xfdb5cb0 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 16. DB::MergeTreeBackgroundExecutor<DB::DynamicRuntimeQueue>::threadFunction() @ 0xfdb6ae0 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 17. ThreadPoolImpl<ThreadFromGlobalPoolImpl<false>>::worker(std::__list_iterator<ThreadFromGlobalPoolImpl<false>, void*>) @ 0x1281d384 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 18. ThreadFromGlobalPoolImpl<false>::ThreadFromGlobalPoolImpl<void ThreadPoolImpl<ThreadFromGlobalPoolImpl<false>>::scheduleImpl<void>(std::function<void ()>, long, std::optional<unsigned long>, bool)::'lambda0'()>(void&&)::'lambda'()::operator()() @ 0x1281fa30 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 19. ThreadPoolImpl<std::thread>::worker(std::__list_iterator<std::thread, void*>) @ 0x1281af3c in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 20. void* std::__thread_proxy[abi:v15000]<std::tuple<std::unique_ptr<std::__thread_struct, std::default_delete<std::__thread_struct>>, void ThreadPoolImpl<std::thread>::scheduleImpl<void>(std::function<void ()>, long, std::optional<unsigned long>, bool)::'lambda0'()>>(void*) @ 0x1281e404 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 21. start_thread @ 0x7e630 in /nix/store/0ckxcm0bnsh64a4vi40d5wjs96i014nl-glibc-2.37-8/lib/libc.so.6
Jul 23 00:31:58 hostname clickhouse-server[151715]: 22. thread_start @ 0xe6edc in /nix/store/0ckxcm0bnsh64a4vi40d5wjs96i014nl-glibc-2.37-8/lib/libc.so.6
Jul 23 00:31:58 hostname clickhouse-server[151715]:  (version 23.3.5.1)
Jul 23 00:31:58 hostname clickhouse-server[151715]: 2023.07.23 00:31:58.538814 [ 151927 ] {} <Error> void DB::MergeTreeBackgroundExecutor<DB::DynamicRuntimeQueue>::routine(DB::TaskRuntimeDataPtr) [Queue = DB::DynamicRuntimeQueue]: Code: 263. DB::Exception: Cannot find target triple aarch64-unknown-linux-gnu error: Unable to find target for this triple (no targets are registered). (CANNOT_COMPILE_CODE), Stack trace (when copying this message, always include the lines below):
Jul 23 00:31:58 hostname clickhouse-server[151715]: 0. Poco::Exception::Exception(String const&, int) @ 0x12abe5e0 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 1. DB::Exception::Exception(DB::Exception::MessageMasked&&, int, bool) @ 0xb1438d4 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 2. DB::Exception::Exception<String&, String&>(int, FormatStringHelperImpl<std::type_identity<String&>::type, std::type_identity<String&>::type>, String&, String&) @ 0xa521a1c in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 3. DB::CHJIT::getTargetMachine() @ 0xf83bdb0 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 4. DB::CHJIT::CHJIT() @ 0xf83b5f0 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 5. DB::compileSortDescriptionIfNeeded(DB::SortDescription&, std::vector<std::shared_ptr<DB::IDataType const>, std::allocator<std::shared_ptr<DB::IDataType const>>> const&, bool) @ 0x104cc430 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 6. DB::MergingSortedAlgorithm::MergingSortedAlgorithm(DB::Block, unsigned long, DB::SortDescription const&, unsigned long, DB::SortingQueueStrategy, unsigned long, DB::WriteBuffer*, bool) @ 0x1026411c in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 7. DB::IMergingTransform<DB::MergingSortedAlgorithm>::IMergingTransform<DB::Block const&, unsigned long&, DB::SortDescription const&, unsigned long&, DB::SortingQueueStrategy&, unsigned long&, DB::WriteBuffer*&, bool&>(unsigned long, DB::Block const&, DB::Block const&, bool, unsigned long, bool, DB::Block const&, unsigned long&, DB::SortDescription const&, unsigned long&, DB::SortingQueueStrategy&, unsigned long&, DB::WriteBuffer*&, bool&) @ 0x10252118 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 8. DB::MergingSortedTransform::MergingSortedTransform(DB::Block const&, unsigned long, DB::SortDescription const&, unsigned long, DB::SortingQueueStrategy, unsigned long, bool, DB::WriteBuffer*, bool, bool, bool) @ 0x10251868 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 9. DB::MergeTask::ExecuteAndFinalizeHorizontalPart::createMergedStream() @ 0xfd9df80 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 10. DB::MergeTask::ExecuteAndFinalizeHorizontalPart::prepare() @ 0xfd9c178 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 11. bool std::__function::__policy_invoker<bool ()>::__call_impl<std::__function::__default_alloc_func<DB::MergeTask::ExecuteAndFinalizeHorizontalPart::subtasks::'lambda'(), bool ()>>(std::__function::__policy_storage const*) @ 0xfda72f0 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 12. DB::MergeTask::ExecuteAndFinalizeHorizontalPart::execute() @ 0xfd9f3dc in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 13. DB::MergeTask::execute() @ 0xfda24c0 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 14. DB::MergePlainMergeTreeTask::executeStep() @ 0x10dd7544 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 15. DB::MergeTreeBackgroundExecutor<DB::DynamicRuntimeQueue>::routine(std::shared_ptr<DB::TaskRuntimeData>) @ 0xfdb5cb0 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 16. DB::MergeTreeBackgroundExecutor<DB::DynamicRuntimeQueue>::threadFunction() @ 0xfdb6ae0 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 17. ThreadPoolImpl<ThreadFromGlobalPoolImpl<false>>::worker(std::__list_iterator<ThreadFromGlobalPoolImpl<false>, void*>) @ 0x1281d384 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 18. ThreadFromGlobalPoolImpl<false>::ThreadFromGlobalPoolImpl<void ThreadPoolImpl<ThreadFromGlobalPoolImpl<false>>::scheduleImpl<void>(std::function<void ()>, long, std::optional<unsigned long>, bool)::'lambda0'()>(void&&)::'lambda'()::operator()() @ 0x1281fa30 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 19. ThreadPoolImpl<std::thread>::worker(std::__list_iterator<std::thread, void*>) @ 0x1281af3c in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 20. void* std::__thread_proxy[abi:v15000]<std::tuple<std::unique_ptr<std::__thread_struct, std::default_delete<std::__thread_struct>>, void ThreadPoolImpl<std::thread>::scheduleImpl<void>(std::function<void ()>, long, std::optional<unsigned long>, bool)::'lambda0'()>>(void*) @ 0x1281e404 in /nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9/bin/clickhouse
Jul 23 00:31:58 hostname clickhouse-server[151715]: 21. start_thread @ 0x7e630 in /nix/store/0ckxcm0bnsh64a4vi40d5wjs96i014nl-glibc-2.37-8/lib/libc.so.6
Jul 23 00:31:58 hostname clickhouse-server[151715]: 22. thread_start @ 0xe6edc in /nix/store/0ckxcm0bnsh64a4vi40d5wjs96i014nl-glibc-2.37-8/lib/libc.so.6
Jul 23 00:31:58 hostname clickhouse-server[151715]:  (version 23.3.5.1)
Jul 23 00:31:58 hostname systemd[1]: clickhouse.service: Deactivated successfully.
```
### Additional context

Ran into this issue while setting up Plausible.

### Notify maintainers

The NixOS service doesn't have a maintainer.
Last change to service: @yu-re-ka

Package maintainer: @orivej

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.37, NixOS, 23.05 (Stoat), 23.05.1994.af8279f65fe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - channels(julius): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245024

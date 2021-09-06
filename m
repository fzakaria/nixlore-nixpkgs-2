From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mold: 0.9.2 -> 0.9.3, apply patch: "Intercept all invocations of ld, ld.gold or ld.lld"
Date: Mon, 06 Sep 2021 02:46:09 +0000
Message-ID: <131830.c913296943@nixpkgs.nixlore.dev>
In-Reply-To: <131830@nixpkgs.nixlore.dev>
References: <131830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131830#issuecomment-913296943
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey, just dropping to say that I've tried to update mold to the latest version to remove the patch (0.9.4) and it fails on darwin.
(the failure is related to endian.h). Checking the source, it seems removed on latest master.
I've tried building latest master and it fails with
```
mold-unstable> In file included from third-party/tbb/include/tbb/../oneapi/tbb/task.h:22:
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/detail/_task.h:221:13: error: aligned deallocation function of type 'void (void *, std::align_val_t) noexcept' is only available on macOS 10.14 or newer
mold-unstable>     virtual ~task() = default;
mold-unstable>             ^
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:66:8: note: in defaulted destructor for 'tbb::detail::d1::task' first required here
mold-unstable> struct start_for : public task {
mold-unstable>        ^
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:66:8: note: in implicit destructor for 'tbb::detail::d1::start_for<tbb::detail::d1::blocked_range<long long>, tbb::detail::d1::parallel_for_body_wrapper<(lambda at elf/compress.cc:72:49), long long>, const tbb::detail::d1::auto_partitioner>' first required here
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:247:5: note: in instantiation of template class 'tbb::detail::d1::start_for<tbb::detail::d1::blocked_range<long long>, tbb::detail::d1::parallel_for_body_wrapper<(lambda at elf/compress.cc:72:49), long long>, const tbb::detail::d1::auto_partitioner>' requested here
mold-unstable>     start_for<Range,Body,const auto_partitioner>::run(range,body,partitioner);
mold-unstable>     ^
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:316:9: note: in instantiation of function template specialization 'tbb::detail::d1::parallel_for<tbb::detail::d1::blocked_range<long long>, tbb::detail::d1::parallel_for_body_wrapper<(lambda at elf/compress.cc:72:49), long long>>' requested here
mold-unstable>         parallel_for(range, body, partitioner);
mold-unstable>         ^
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:355:5: note: in instantiation of function template specialization 'tbb::detail::d1::parallel_for_impl<long long, (lambda at elf/compress.cc:72:49), const tbb::detail::d1::auto_partitioner>' requested here
mold-unstable>     parallel_for_impl<Index,Function,const auto_partitioner>(first, last, static_cast<Index>(1), f, auto_partitioner());
mold-unstable>     ^
mold-unstable> elf/compress.cc:72:8: note: in instantiation of function template specialization 'tbb::detail::d1::parallel_for<long long, (lambda at elf/compress.cc:72:49)>' requested here
mold-unstable>   tbb::parallel_for((i64)0, (i64)inputs.size(), [&](i64 i) {
mold-unstable>        ^
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/detail/_task.h:221:13: note: if you supply your own aligned allocation functions, use -faligned-allocation to silence this diagnostic
mold-unstable>     virtual ~task() = default;
mold-unstable>             ^
mold-unstable> In file included from elf/compress.cc:17:
mold-unstable> In file included from third-party/tbb/include/tbb/parallel_for_each.h:17:
mold-unstable> In file included from third-party/tbb/include/tbb/../oneapi/tbb/parallel_for_each.h:27:
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:66:8: error: aligned deallocation function of type 'void (void *, std::align_val_t) noexcept' is only available on macOS 10.14 or newer
mold-unstable> struct start_for : public task {
mold-unstable>        ^
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:66:8: note: in implicit destructor for 'tbb::detail::d1::start_for<tbb::detail::d1::blocked_range<long long>, tbb::detail::d1::parallel_for_body_wrapper<(lambda at elf/compress.cc:72:49), long long>, const tbb::detail::d1::auto_partitioner>' first required here
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:247:5: note: in instantiation of template class 'tbb::detail::d1::start_for<tbb::detail::d1::blocked_range<long long>, tbb::detail::d1::parallel_for_body_wrapper<(lambda at elf/compress.cc:72:49), long long>, const tbb::detail::d1::auto_partitioner>' requested here
mold-unstable>     start_for<Range,Body,const auto_partitioner>::run(range,body,partitioner);
mold-unstable>     ^
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:316:9: note: in instantiation of function template specialization 'tbb::detail::d1::parallel_for<tbb::detail::d1::blocked_range<long long>, tbb::detail::d1::parallel_for_body_wrapper<(lambda at elf/compress.cc:72:49), long long>>' requested here
mold-unstable>         parallel_for(range, body, partitioner);
mold-unstable>         ^
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:355:5: note: in instantiation of function template specialization 'tbb::detail::d1::parallel_for_impl<long long, (lambda at elf/compress.cc:72:49), const tbb::detail::d1::auto_partitioner>' requested here
mold-unstable>     parallel_for_impl<Index,Function,const auto_partitioner>(first, last, static_cast<Index>(1), f, auto_partitioner());
mold-unstable>     ^
mold-unstable> elf/compress.cc:72:8: note: in instantiation of function template specialization 'tbb::detail::d1::parallel_for<long long, (lambda at elf/compress.cc:72:49)>' requested here
mold-unstable>   tbb::parallel_for((i64)0, (i64)inputs.size(), [&](i64 i) {
mold-unstable>        ^
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:66:8: note: if you supply your own aligned allocation functions, use -faligned-allocation to silence this diagnostic
mold-unstable> struct start_for : public task {
mold-unstable>        ^
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:66:8: error: aligned deallocation function of type 'void (void *, std::align_val_t) noexcept' is only available on macOS 10.14 or newer
mold-unstable> struct start_for : public task {
mold-unstable>        ^
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:66:8: note: in implicit destructor for 'tbb::detail::d1::start_for<tbb::detail::d1::blocked_range<long long>, tbb::detail::d1::parallel_for_body_wrapper<(lambda at elf/compress.cc:101:49), long long>, const tbb::detail::d1::auto_partitioner>' first required here
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:247:5: note: in instantiation of template class 'tbb::detail::d1::start_for<tbb::detail::d1::blocked_range<long long>, tbb::detail::d1::parallel_for_body_wrapper<(lambda at elf/compress.cc:101:49), long long>, const tbb::detail::d1::auto_partitioner>' requested here
mold-unstable>     start_for<Range,Body,const auto_partitioner>::run(range,body,partitioner);
mold-unstable>     ^
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:316:9: note: in instantiation of function template specialization 'tbb::detail::d1::parallel_for<tbb::detail::d1::blocked_range<long long>, tbb::detail::d1::parallel_for_body_wrapper<(lambda at elf/compress.cc:101:49), long long>>' requested here
mold-unstable>         parallel_for(range, body, partitioner);
mold-unstable>         ^
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:355:5: note: in instantiation of function template specialization 'tbb::detail::d1::parallel_for_impl<long long, (lambda at elf/compress.cc:101:49), const tbb::detail::d1::auto_partitioner>' requested here
mold-unstable>     parallel_for_impl<Index,Function,const auto_partitioner>(first, last, static_cast<Index>(1), f, auto_partitioner());
mold-unstable>     ^
mold-unstable> elf/compress.cc:101:8: note: in instantiation of function template specialization 'tbb::detail::d1::parallel_for<long long, (lambda at elf/compress.cc:101:49)>' requested here
mold-unstable>   tbb::parallel_for((i64)0, (i64)shards.size(), [&](i64 i) {
mold-unstable>        ^
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:66:8: note: if you supply your own aligned allocation functions, use -faligned-allocation to silence this diagnostic
mold-unstable> struct start_for : public task {
mold-unstable>        ^
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:66:8: error: aligned deallocation function of type 'void (void *, std::align_val_t) noexcept' is only available on macOS 10.14 or newer
mold-unstable> struct start_for : public task {
mold-unstable>        ^
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:66:8: note: in implicit destructor for 'tbb::detail::d1::start_for<tbb::detail::d1::blocked_range<long long>, tbb::detail::d1::parallel_for_body_wrapper<(lambda at elf/compress.cc:120:49), long long>, const tbb::detail::d1::auto_partitioner>' first required here
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:247:5: note: in instantiation of template class 'tbb::detail::d1::start_for<tbb::detail::d1::blocked_range<long long>, tbb::detail::d1::parallel_for_body_wrapper<(lambda at elf/compress.cc:120:49), long long>, const tbb::detail::d1::auto_partitioner>' requested here
mold-unstable>     start_for<Range,Body,const auto_partitioner>::run(range,body,partitioner);
mold-unstable>     ^
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:316:9: note: in instantiation of function template specialization 'tbb::detail::d1::parallel_for<tbb::detail::d1::blocked_range<long long>, tbb::detail::d1::parallel_for_body_wrapper<(lambda at elf/compress.cc:120:49), long long>>' requested here
mold-unstable>         parallel_for(range, body, partitioner);
mold-unstable>         ^
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:355:5: note: in instantiation of function template specialization 'tbb::detail::d1::parallel_for_impl<long long, (lambda at elf/compress.cc:120:49), const tbb::detail::d1::auto_partitioner>' requested here
mold-unstable>     parallel_for_impl<Index,Function,const auto_partitioner>(first, last, static_cast<Index>(1), f, auto_partitioner());
mold-unstable>     ^
mold-unstable> elf/compress.cc:120:8: note: in instantiation of function template specialization 'tbb::detail::d1::parallel_for<long long, (lambda at elf/compress.cc:120:49)>' requested here
mold-unstable>   tbb::parallel_for((i64)0, (i64)inputs.size(), [&](i64 i) {
mold-unstable>        ^
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:66:8: note: if you supply your own aligned allocation functions, use -faligned-allocation to silence this diagnostic
mold-unstable> struct start_for : public task {
mold-unstable>        ^
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:66:8: error: aligned deallocation function of type 'void (void *, std::align_val_t) noexcept' is only available on macOS 10.14 or newer
mold-unstable> struct start_for : public task {
mold-unstable>        ^
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:66:8: note: in implicit destructor for 'tbb::detail::d1::start_for<tbb::detail::d1::blocked_range<long long>, tbb::detail::d1::parallel_for_body_wrapper<(lambda at elf/compress.cc:154:49), long long>, const tbb::detail::d1::auto_partitioner>' first required here
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:247:5: note: in instantiation of template class 'tbb::detail::d1::start_for<tbb::detail::d1::blocked_range<long long>, tbb::detail::d1::parallel_for_body_wrapper<(lambda at elf/compress.cc:154:49), long long>, const tbb::detail::d1::auto_partitioner>' requested here
mold-unstable>     start_for<Range,Body,const auto_partitioner>::run(range,body,partitioner);
mold-unstable>     ^
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:316:9: note: in instantiation of function template specialization 'tbb::detail::d1::parallel_for<tbb::detail::d1::blocked_range<long long>, tbb::detail::d1::parallel_for_body_wrapper<(lambda at elf/compress.cc:154:49), long long>>' requested here
mold-unstable>         parallel_for(range, body, partitioner);
mold-unstable>         ^
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:355:5: note: in instantiation of function template specialization 'tbb::detail::d1::parallel_for_impl<long long, (lambda at elf/compress.cc:154:49), const tbb::detail::d1::auto_partitioner>' requested here
mold-unstable>     parallel_for_impl<Index,Function,const auto_partitioner>(first, last, static_cast<Index>(1), f, auto_partitioner());
mold-unstable>     ^
mold-unstable> elf/compress.cc:154:8: note: in instantiation of function template specialization 'tbb::detail::d1::parallel_for<long long, (lambda at elf/compress.cc:154:49)>' requested here
mold-unstable>   tbb::parallel_for((i64)0, (i64)shards.size(), [&](i64 i) {
mold-unstable>        ^
mold-unstable> third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:66:8: note: if you supply your own aligned allocation functions, use -faligned-allocation to silence this diagnostic
mold-unstable> struct start_for : public task {
mold-unstable>        ^
mold-unstable> 5 errors generated.
mold-unstable> make: *** [<builtin>: elf/compress.o] Error 1
error: builder for '/nix/store/n11f4jqc10d1w51xdpzpwi842fvx81rw-mold-unstable-2021-09-05.drv' failed with exit code 2;
       last 10 log lines:
       >     parallel_for_impl<Index,Function,const auto_partitioner>(first, last, static_cast<Index>(1), f, auto_partitioner());
       >     ^
       > elf/compress.cc:154:8: note: in instantiation of function template specialization 'tbb::detail::d1::parallel_for<long long, (lambda at elf/compress.cc:154:49)>' requested here
       >   tbb::parallel_for((i64)0, (i64)shards.size(), [&](i64 i) {
       >        ^
       > third-party/tbb/include/tbb/../oneapi/tbb/parallel_for.h:66:8: note: if you supply your own aligned allocation functions, use -faligned-allocation to silence this diagnostic
       > struct start_for : public task {
       >        ^
       > 5 errors generated.
       > make: *** [<builtin>: elf/compress.o] Error 1
       For full logs, run 'nix log /nix/store/n11f4jqc10d1w51xdpzpwi842fvx81rw-mold-unstable-2021-09-05.drv'.
```
it looks like an update would have to mark it broken on darwin, that's why I didn't make a PR.

just saying that I think the project is interesting, feel free to ping me if you need reviews for PRs to update it.

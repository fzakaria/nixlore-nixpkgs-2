From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] phpExtensions.couchbase: 3.2.2 -> 4.1.4
Date: Fri, 30 Jun 2023 07:29:48 +0000
Message-ID: <240673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240673
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently unable to build because of:

nix build .#php82.extensions.couchbase -L
```
❯ nix build .#php.extensions.couchbase -L --impure
php-couchbase> [ 93%] Building CXX object deps/couchbase-cxx-client/CMakeFiles/couchbase_cxx_client.dir/core/io/mcbp_session.cxx.o
php-couchbase> cd /build/couchbase-4.1.4/cmake-build/deps/couchbase-cxx-client && /nix/store/rzhpy402dbc2kpk3xz87csnm0xiaw53b-gcc-wrapper-12.3.0/bin/g++ -DHAVE_BACKTRACE=1 -DHAVE_DLADDR=1 -DSPDLOG_COMPILED_LIB -DSPDLOG_FMT_EXTERNAL -D_GNU_SOURCE=1 -I/build/couchbase-4.1.4/src/deps/couchbase-cxx-client -I/build/couchbase-4.1.4/src/deps/couchbase-cxx-client/private -I/build/couchbase-4.1.4/cmake-build/deps/couchbase-cxx-client/third_party/snappy -I/build/couchbase-4.1.4/src/deps/couchbase-cxx-client/third_party/snappy -I/build/couchbase-4.1.4/src/deps/couchbase-cxx-client/SYSTEM -I/build/couchbase-4.1.4/src/deps/couchbase-cxx-client/third_party/jsonsl -I/build/couchbase-4.1.4/src/deps/couchbase-cxx-client/third_party/hdr_histogram_c/src -isystem /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/third_party/expected/include -isystem /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/third_party/cxx_function -isystem /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/third_party/spdlog/include -isystem /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/third_party/fmt/include -isystem /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/third_party/json/external/PEGTL/include -isystem /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/third_party/json/include -isystem /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/third_party/asio/asio/include -isystem /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/third_party/gsl/include -isystem /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/third_party/http_parser/include -g -O2 -std=c++17 -O2 -g -DNDEBUG -std=gnu++17 -fPIC -fdiagnostics-color=always -ggdb3 -MD -MT deps/couchbase-cxx-client/CMakeFiles/couchbase_cxx_client.dir/core/io/mcbp_session.cxx.o -MF CMakeFiles/couchbase_cxx_client.dir/core/io/mcbp_session.cxx.o.d -o CMakeFiles/couchbase_cxx_client.dir/core/io/mcbp_session.cxx.o -c /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/core/io/mcbp_session.cxx
php-couchbase> In file included from /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_tree.h:63,
php-couchbase>                  from /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/set:60,
php-couchbase>                  from /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/couchbase/key_value_error_map_info.hxx:23,
php-couchbase>                  from /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/core/response_handler.hxx:20,
php-couchbase>                  from /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/core/io/mcbp_session.hxx:21,
php-couchbase>                  from /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/core/io/mcbp_session.cxx:18:
php-couchbase> In static member function 'static _Tp* std::__copy_move<_IsMove, true, std::random_access_iterator_tag>::__copy_m(const _Tp*, const _Tp*, _Tp*) [with _Tp = std::byte; bool _IsMove = false]',
php-couchbase>     inlined from '_OI std::__copy_move_a2(_II, _II, _OI) [with bool _IsMove = false; _II = const byte*; _OI = byte*]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_algobase.h:495:30,
php-couchbase>     inlined from '_OI std::__copy_move_a1(_II, _II, _OI) [with bool _IsMove = false; _II = const byte*; _OI = byte*]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_algobase.h:522:42,
php-couchbase>     inlined from '_OI std::__copy_move_a(_II, _II, _OI) [with bool _IsMove = false; _II = __gnu_cxx::__normal_iterator<const byte*, vector<byte> >; _OI = __gnu_cxx::__normal_iterator<byte*, vector<byte> >]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_algobase.h:529:31,
php-couchbase>     inlined from '_OI std::copy(_II, _II, _OI) [with _II = __gnu_cxx::__normal_iterator<const byte*, vector<byte> >; _OI = __gnu_cxx::__normal_iterator<byte*, vector<byte> >]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_algobase.h:620:7,
php-couchbase>     inlined from 'std::vector<std::byte> couchbase::core::protocol::client_request<Body>::generate_payload(bool) [with Body = couchbase::core::protocol::get_cluster_config_request_body]' at /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/core/protocol/client_request.hxx:155:33:
php-couchbase> /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_algobase.h:431:30: warning: 'void* __builtin_memmove(void*, const void*, long unsigned int)' writing 1 or more bytes into a region of size 0 overflows the destination [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wstringop-overflow=-Wstringop-overflow=8;;]
php-couchbase>   431 |             __builtin_memmove(__result, __first, sizeof(_Tp) * _Num);
php-couchbase>       |             ~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
php-couchbase> In file included from /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/x86_64-unknown-linux-gnu/bits/c++allocator.h:33,
php-couchbase>                  from /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/allocator.h:46,
php-couchbase>                  from /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_tree.h:64:
php-couchbase> In member function '_Tp* std::__new_allocator<_Tp>::allocate(size_type, const void*) [with _Tp = std::byte]',
php-couchbase>     inlined from 'static _Tp* std::allocator_traits<std::allocator<_Tp1> >::allocate(allocator_type&, size_type) [with _Tp = std::byte]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/alloc_traits.h:464:28,
php-couchbase>     inlined from 'std::_Vector_base<_Tp, _Alloc>::pointer std::_Vector_base<_Tp, _Alloc>::_M_allocate(std::size_t) [with _Tp = std::byte; _Alloc = std::allocator<std::byte>]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_vector.h:378:33,
php-couchbase>     inlined from 'void std::_Vector_base<_Tp, _Alloc>::_M_create_storage(std::size_t) [with _Tp = std::byte; _Alloc = std::allocator<std::byte>]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_vector.h:395:44,
php-couchbase>     inlined from 'std::_Vector_base<_Tp, _Alloc>::_Vector_base(std::size_t, const allocator_type&) [with _Tp = std::byte; _Alloc = std::allocator<std::byte>]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_vector.h:332:26,
php-couchbase>     inlined from 'std::vector<_Tp, _Alloc>::vector(size_type, const value_type&, const allocator_type&) [with _Tp = std::byte; _Alloc = std::allocator<std::byte>]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_vector.h:566:47,
php-couchbase>     inlined from 'std::vector<std::byte> couchbase::core::protocol::client_request<Body>::generate_payload(bool) [with Body = couchbase::core::protocol::get_cluster_config_request_body]' at /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/core/protocol/client_request.hxx:120:32:
php-couchbase> /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/new_allocator.h:137:55: note: at offset 24 into destination object of size 24 allocated by 'operator new'
php-couchbase>   137 |         return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
php-couchbase>       |                                                       ^
php-couchbase> In static member function 'static _Tp* std::__copy_move<_IsMove, true, std::random_access_iterator_tag>::__copy_m(const _Tp*, const _Tp*, _Tp*) [with _Tp = std::byte; bool _IsMove = false]',
php-couchbase>     inlined from '_OI std::__copy_move_a2(_II, _II, _OI) [with bool _IsMove = false; _II = const byte*; _OI = byte*]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_algobase.h:495:30,
php-couchbase>     inlined from '_OI std::__copy_move_a1(_II, _II, _OI) [with bool _IsMove = false; _II = const byte*; _OI = byte*]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_algobase.h:522:42,
php-couchbase>     inlined from '_OI std::__copy_move_a(_II, _II, _OI) [with bool _IsMove = false; _II = __gnu_cxx::__normal_iterator<const byte*, vector<byte> >; _OI = __gnu_cxx::__normal_iterator<byte*, vector<byte> >]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_algobase.h:529:31,
php-couchbase>     inlined from '_OI std::copy(_II, _II, _OI) [with _II = __gnu_cxx::__normal_iterator<const byte*, vector<byte> >; _OI = __gnu_cxx::__normal_iterator<byte*, vector<byte> >]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_algobase.h:620:7,
php-couchbase>     inlined from 'std::vector<std::byte> couchbase::core::protocol::client_request<Body>::generate_payload(bool) [with Body = couchbase::core::protocol::sasl_list_mechs_request_body]' at /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/core/protocol/client_request.hxx:155:33:
php-couchbase> /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_algobase.h:431:30: warning: 'void* __builtin_memmove(void*, const void*, long unsigned int)' writing 1 or more bytes into a region of size 0 overflows the destination [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wstringop-overflow=-Wstringop-overflow=8;;]
php-couchbase>   431 |             __builtin_memmove(__result, __first, sizeof(_Tp) * _Num);
php-couchbase>       |             ~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
php-couchbase> In member function '_Tp* std::__new_allocator<_Tp>::allocate(size_type, const void*) [with _Tp = std::byte]',
php-couchbase>     inlined from 'static _Tp* std::allocator_traits<std::allocator<_Tp1> >::allocate(allocator_type&, size_type) [with _Tp = std::byte]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/alloc_traits.h:464:28,
php-couchbase>     inlined from 'std::_Vector_base<_Tp, _Alloc>::pointer std::_Vector_base<_Tp, _Alloc>::_M_allocate(std::size_t) [with _Tp = std::byte; _Alloc = std::allocator<std::byte>]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_vector.h:378:33,
php-couchbase>     inlined from 'void std::_Vector_base<_Tp, _Alloc>::_M_create_storage(std::size_t) [with _Tp = std::byte; _Alloc = std::allocator<std::byte>]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_vector.h:395:44,
php-couchbase>     inlined from 'std::_Vector_base<_Tp, _Alloc>::_Vector_base(std::size_t, const allocator_type&) [with _Tp = std::byte; _Alloc = std::allocator<std::byte>]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_vector.h:332:26,
php-couchbase>     inlined from 'std::vector<_Tp, _Alloc>::vector(size_type, const value_type&, const allocator_type&) [with _Tp = std::byte; _Alloc = std::allocator<std::byte>]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_vector.h:566:47,
php-couchbase>     inlined from 'std::vector<std::byte> couchbase::core::protocol::client_request<Body>::generate_payload(bool) [with Body = couchbase::core::protocol::sasl_list_mechs_request_body]' at /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/core/protocol/client_request.hxx:120:32:
php-couchbase> /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/new_allocator.h:137:55: note: at offset 24 into destination object of size 24 allocated by 'operator new'
php-couchbase>   137 |         return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
php-couchbase>       |                                                       ^
php-couchbase> In static member function 'static _Tp* std::__copy_move<_IsMove, true, std::random_access_iterator_tag>::__copy_m(const _Tp*, const _Tp*, _Tp*) [with _Tp = std::byte; bool _IsMove = false]',
php-couchbase>     inlined from '_OI std::__copy_move_a2(_II, _II, _OI) [with bool _IsMove = false; _II = const byte*; _OI = byte*]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_algobase.h:495:30,
php-couchbase>     inlined from '_OI std::__copy_move_a1(_II, _II, _OI) [with bool _IsMove = false; _II = const byte*; _OI = byte*]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_algobase.h:522:42,
php-couchbase>     inlined from '_OI std::__copy_move_a(_II, _II, _OI) [with bool _IsMove = false; _II = __gnu_cxx::__normal_iterator<const byte*, vector<byte> >; _OI = __gnu_cxx::__normal_iterator<byte*, vector<byte> >]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_algobase.h:529:31,
php-couchbase>     inlined from '_OI std::copy(_II, _II, _OI) [with _II = __gnu_cxx::__normal_iterator<const byte*, vector<byte> >; _OI = __gnu_cxx::__normal_iterator<byte*, vector<byte> >]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_algobase.h:620:7,
php-couchbase>     inlined from 'std::vector<std::byte> couchbase::core::protocol::client_request<Body>::generate_payload(bool) [with Body = couchbase::core::protocol::mcbp_noop_request_body]' at /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/core/protocol/client_request.hxx:155:33:
php-couchbase> /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_algobase.h:431:30: warning: 'void* __builtin_memmove(void*, const void*, long unsigned int)' writing 1 or more bytes into a region of size 0 overflows the destination [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wstringop-overflow=-Wstringop-overflow=8;;]
php-couchbase>   431 |             __builtin_memmove(__result, __first, sizeof(_Tp) * _Num);
php-couchbase>       |             ~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
php-couchbase> In member function '_Tp* std::__new_allocator<_Tp>::allocate(size_type, const void*) [with _Tp = std::byte]',
php-couchbase>     inlined from 'static _Tp* std::allocator_traits<std::allocator<_Tp1> >::allocate(allocator_type&, size_type) [with _Tp = std::byte]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/alloc_traits.h:464:28,
php-couchbase>     inlined from 'std::_Vector_base<_Tp, _Alloc>::pointer std::_Vector_base<_Tp, _Alloc>::_M_allocate(std::size_t) [with _Tp = std::byte; _Alloc = std::allocator<std::byte>]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_vector.h:378:33,
php-couchbase>     inlined from 'void std::_Vector_base<_Tp, _Alloc>::_M_create_storage(std::size_t) [with _Tp = std::byte; _Alloc = std::allocator<std::byte>]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_vector.h:395:44,
php-couchbase>     inlined from 'std::_Vector_base<_Tp, _Alloc>::_Vector_base(std::size_t, const allocator_type&) [with _Tp = std::byte; _Alloc = std::allocator<std::byte>]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_vector.h:332:26,
php-couchbase>     inlined from 'std::vector<_Tp, _Alloc>::vector(size_type, const value_type&, const allocator_type&) [with _Tp = std::byte; _Alloc = std::allocator<std::byte>]' at /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/stl_vector.h:566:47,
php-couchbase>     inlined from 'std::vector<std::byte> couchbase::core::protocol::client_request<Body>::generate_payload(bool) [with Body = couchbase::core::protocol::mcbp_noop_request_body]' at /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/core/protocol/client_request.hxx:120:32:
php-couchbase> /nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0/include/c++/12.3.0/bits/new_allocator.h:137:55: note: at offset 24 into destination object of size 24 allocated by 'operator new'
php-couchbase>   137 |         return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
php-couchbase>       |                                                       ^
php-couchbase> [ 93%] Building CXX object deps/couchbase-cxx-client/CMakeFiles/couchbase_cxx_client.dir/core/transactions/atr_cleanup_entry.cxx.o
php-couchbase> cd /build/couchbase-4.1.4/cmake-build/deps/couchbase-cxx-client && /nix/store/rzhpy402dbc2kpk3xz87csnm0xiaw53b-gcc-wrapper-12.3.0/bin/g++ -DHAVE_BACKTRACE=1 -DHAVE_DLADDR=1 -DSPDLOG_COMPILED_LIB -DSPDLOG_FMT_EXTERNAL -D_GNU_SOURCE=1 -I/build/couchbase-4.1.4/src/deps/couchbase-cxx-client -I/build/couchbase-4.1.4/src/deps/couchbase-cxx-client/private -I/build/couchbase-4.1.4/cmake-build/deps/couchbase-cxx-client/third_party/snappy -I/build/couchbase-4.1.4/src/deps/couchbase-cxx-client/third_party/snappy -I/build/couchbase-4.1.4/src/deps/couchbase-cxx-client/SYSTEM -I/build/couchbase-4.1.4/src/deps/couchbase-cxx-client/third_party/jsonsl -I/build/couchbase-4.1.4/src/deps/couchbase-cxx-client/third_party/hdr_histogram_c/src -isystem /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/third_party/expected/include -isystem /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/third_party/cxx_function -isystem /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/third_party/spdlog/include -isystem /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/third_party/fmt/include -isystem /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/third_party/json/external/PEGTL/include -isystem /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/third_party/json/include -isystem /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/third_party/asio/asio/include -isystem /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/third_party/gsl/include -isystem /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/third_party/http_parser/include -g -O2 -std=c++17 -O2 -g -DNDEBUG -std=gnu++17 -fPIC -fdiagnostics-color=always -ggdb3 -MD -MT deps/couchbase-cxx-client/CMakeFiles/couchbase_cxx_client.dir/core/transactions/atr_cleanup_entry.cxx.o -MF CMakeFiles/couchbase_cxx_client.dir/core/transactions/atr_cleanup_entry.cxx.o.d -o CMakeFiles/couchbase_cxx_client.dir/core/transactions/atr_cleanup_entry.cxx.o -c /build/couchbase-4.1.4/src/deps/couchbase-cxx-client/core/transactions/atr_cleanup_entry.cxx
~/C/N/nixpkgs > php/fix-couchbase-extension +5  [!] ✘ exit      
```
###### Description of changes

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/240673
base-commit: dc1e084840ea4c76ab7533ac2b69f31ed57ef615

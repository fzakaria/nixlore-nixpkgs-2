From: "meithecatte" <meithecatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Isabelle fails to build image with HOL-Library
Date: Fri, 02 Oct 2020 18:58:50 +0000
Message-ID: <99399.c702904317@nixpkgs.nixlore.dev>
In-Reply-To: <99399@nixpkgs.nixlore.dev>
References: <99399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99399#issuecomment-702904317
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, there's no `z3 4.4.0` in nixpkgs right now. I tried bringing back the definition from git history, but that yields the following error:
```
In file included from /nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/algorithm:60,
                 from ../src/util/hash.h:22,
                 from ../src/util/hashtable.h:26,
                 from ../src/util/str_hashtable.h:24,
                 from ../src/util/debug.cpp:24:
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/utility: In function 'constexpr typename std::tuple_element<_Int, std::pair<_Tp1, _Tp2> >::type&& std::get(std::pair<_Tp1, _Tp2>&&)':
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/utility:225:57: error: no matching function for call to 'move()'
  225 |     { return __pair_get<_Int>::__move_get(std::move(__in)); }
      |                                                         ^
In file included from /nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/bits/nested_exception.h:40,
                 from /nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/exception:144,
                 from /nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/ios:39,
                 from /nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/ostream:38,
                 from /nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/iostream:39,
                 from ../src/util/debug.cpp:23:
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/bits/move.h:99:5: note: candidate: 'template<class _Tp> constexpr typename std::remove_reference<_Tp>::type&& std::move(_Tp&&)'
   99 |     move(_Tp&& __t) noexcept
      |     ^~~~
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/bits/move.h:99:5: note:   template argument deduction/substitution failed:
In file included from /nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/algorithm:60,
                 from ../src/util/hash.h:22,
                 from ../src/util/hashtable.h:26,
                 from ../src/util/str_hashtable.h:24,
                 from ../src/util/debug.cpp:24:
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/utility:225:57: note:   candidate expects 1 argument, 0 provided
  225 |     { return __pair_get<_Int>::__move_get(std::move(__in)); }
      |                                                         ^
In file included from /nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/bits/char_traits.h:39,
                 from /nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/ios:40,
                 from /nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/ostream:38,
                 from /nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/iostream:39,
                 from ../src/util/debug.cpp:23:
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/bits/stl_algobase.h:497:5: note: candidate: 'template<class _II, class _OI> _OI std::move(_II, _II, _OI)'
  497 |     move(_II __first, _II __last, _OI __result)
      |     ^~~~
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/bits/stl_algobase.h:497:5: note:   template argument deduction/substitution failed:
In file included from /nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/algorithm:60,
                 from ../src/util/hash.h:22,
                 from ../src/util/hashtable.h:26,
                 from ../src/util/str_hashtable.h:24,
                 from ../src/util/debug.cpp:24:
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/utility:225:57: note:   candidate expects 3 arguments, 0 provided
  225 |     { return __pair_get<_Int>::__move_get(std::move(__in)); }
      |                                                         ^
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/utility: In function 'constexpr const typename std::tuple_element<_Int, std::pair<_Tp1, _Tp2> >::type&& std::get(const std::pair<_Tp1, _Tp2>&&)':
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/utility:235:63: error: no matching function for call to 'move()'
  235 |     { return __pair_get<_Int>::__const_move_get(std::move(__in)); }
      |                                                               ^
In file included from /nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/bits/nested_exception.h:40,
                 from /nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/exception:144,
                 from /nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/ios:39,
                 from /nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/ostream:38,
                 from /nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/iostream:39,
                 from ../src/util/debug.cpp:23:
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/bits/move.h:99:5: note: candidate: 'template<class _Tp> constexpr typename std::remove_reference<_Tp>::type&& std::move(_Tp&&)'
   99 |     move(_Tp&& __t) noexcept
      |     ^~~~
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/bits/move.h:99:5: note:   template argument deduction/substitution failed:
In file included from /nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/algorithm:60,
                 from ../src/util/hash.h:22,
                 from ../src/util/hashtable.h:26,
                 from ../src/util/str_hashtable.h:24,
                 from ../src/util/debug.cpp:24:
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/utility:235:63: note:   candidate expects 1 argument, 0 provided
  235 |     { return __pair_get<_Int>::__const_move_get(std::move(__in)); }
      |                                                               ^
In file included from /nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/bits/char_traits.h:39,
                 from /nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/ios:40,
                 from /nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/ostream:38,
                 from /nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/iostream:39,
                 from ../src/util/debug.cpp:23:
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/bits/stl_algobase.h:497:5: note: candidate: 'template<class _II, class _OI> _OI std::move(_II, _II, _OI)'
  497 |     move(_II __first, _II __last, _OI __result)
      |     ^~~~
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/bits/stl_algobase.h:497:5: note:   template argument deduction/substitution failed:
In file included from /nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/algorithm:60,
                 from ../src/util/hash.h:22,
                 from ../src/util/hashtable.h:26,
                 from ../src/util/str_hashtable.h:24,
                 from ../src/util/debug.cpp:24:
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/utility:235:63: note:   candidate expects 3 arguments, 0 provided
  235 |     { return __pair_get<_Int>::__const_move_get(std::move(__in)); }
      |                                                               ^
In file included from /nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/algorithm:62,
                 from ../src/util/hash.h:22,
                 from ../src/util/hashtable.h:26,
                 from ../src/util/str_hashtable.h:24,
                 from ../src/util/debug.cpp:24:
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/bits/stl_algo.h: In function '_RandomAccessIterator std::__sample(_InputIterator, _InputIterator, std::input_iterator_tag, _RandomAccessIterator, std::random_access_iterator_tag, _Size, _UniformRandomBitGenerator&&)':
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/bits/stl_algo.h:5762:21: error: expected ',' before '++' token
 5762 |    __out[__sample_sz++] = *__first;
      |                     ^~
      |                     ,
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/bits/stl_algo.h:5762:21: error: expected identifier before '++' token
 5762 |    __out[__sample_sz++] = *__first;
      |                     ^~
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/bits/stl_algo.h: In lambda function:
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/bits/stl_algo.h:5762:25: error: expected '{' before '=' token
 5762 |    __out[__sample_sz++] = *__first;
      |                         ^
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/bits/stl_algo.h: In lambda function:
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/bits/stl_algo.h:5770:17: error: expected '{' before '=' token
 5770 |      __out[__k] = *__first;
      |                 ^
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/bits/stl_algo.h: In function '_OutputIterator std::__sample(_ForwardIterator, _ForwardIterator, std::forward_iterator_tag, _OutputIterator, _Cat, _Size, _UniformRandomBitGenerator&&)':
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/bits/stl_algo.h:5810:14: error: expected primary-expression before '=' token
 5810 |     *__out++ = *__first;
      |              ^
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/bits/stl_algo.h:5821:14: error: expected primary-expression before '=' token
 5821 |     *__out++ = *__first;
      |              ^
/nix/store/h31cy7jm6g7cfqbhc5pm4rf9c53i3qfb-gcc-9.3.0/include/c++/9.3.0/bits/stl_algo.h:5834:15: error: expected primary-expression before '=' token
 5834 |      *__out++ = *__first;
      |               ^
../src/util/debug.cpp: In function 'void invoke_gdb()':
../src/util/debug.cpp:79:29: error: cannot convert 'std::basic_istream<char>' to 'bool' in initialization
   79 |         bool ok = (std::cin >> result);
      |                   ~~~~~~~~~~^~~~~~~~~~
      |                             |
      |                             std::basic_istream<char>
make: *** [Makefile:48: util/debug.o] Error 1
make: *** Waiting for unfinished jobs....
builder for '/nix/store/wdwm61nmqdr51dnibnjqj322wf91742i-z3-4.4.0.drv' failed with exit code 2
error: build of '/nix/store/wdwm61nmqdr51dnibnjqj322wf91742i-z3-4.4.0.drv' failed
```
I mentioned the issue in #isabelle on Freenode, and they are fairly certain that the z3 version is the issue. They also mentioned that, for this reason, they don't really like when distros package Isabelle...

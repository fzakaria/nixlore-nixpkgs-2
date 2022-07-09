From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapnik: 3.1.0 -> unstable-2022-04-14
Date: Sat, 09 Jul 2022 03:07:31 +0000
Message-ID: <146039.c1179467667@nixpkgs.nixlore.dev>
In-Reply-To: <146039@nixpkgs.nixlore.dev>
References: <146039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146039#issuecomment-1179467667
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps reconsider, in light of PR #180578

In fact, mapnik's tests fail in #179406, so we need the mapnik upgrade.
I tried applying a60e669 there but mapnik fails to build with
```
/build/source/benchmark/src/test_png_encoding2.cpp:6:10: error: 'shared_ptr' in namespace 'std' does not name a template type
    6 |     std::shared_ptr<mapnik::image_rgba8> im_;
      |          ^~~~~~~~~~
/build/source/benchmark/src/test_png_encoding2.cpp:3:1: note: 'std::shared_ptr' is defined in header '<memory>'; did you forget to '#include <memory>'?
    2 | #include "compare_images.hpp"
  +++ |+#include <memory>
    3 |
/build/source/benchmark/src/test_png_encoding2.cpp: In constructor 'test::test(const mapnik::parameters&)':
/build/source/benchmark/src/test_png_encoding2.cpp:16:9: error: 'im_' was not declared in this scope
   16 |         im_ = std::make_shared<mapnik::image_rgba8>(reader->width(),reader->height());
      |         ^~~
/build/source/benchmark/src/test_png_encoding2.cpp:16:20: error: 'make_shared' is not a member of 'std'
   16 |         im_ = std::make_shared<mapnik::image_rgba8>(reader->width(),reader->height());
      |                    ^~~~~~~~~~~
/build/source/benchmark/src/test_png_encoding2.cpp:16:20: note: 'std::make_shared' is defined in header '<memory>'; did you forget to '#include <memory>'?
/build/source/benchmark/src/test_png_encoding2.cpp:16:51: error: expected primary-expression before '>' token
   16 |         im_ = std::make_shared<mapnik::image_rgba8>(reader->width(),reader->height());
      |                                                   ^
/build/source/benchmark/src/test_png_encoding2.cpp: In member function 'virtual bool test::validate() const':
/build/source/benchmark/src/test_png_encoding2.cpp:23:31: error: 'im_' was not declared in this scope
   23 |         mapnik::save_to_file(*im_,actual, "png8:m=h:z=1");
      |                               ^~~
/build/source/benchmark/src/test_png_encoding2.cpp: In member function 'virtual bool test::operator()() const':
/build/source/benchmark/src/test_png_encoding2.cpp:31:43: error: 'im_' was not declared in this scope
   31 |             out = mapnik::save_to_string(*im_,"png8:m=h:z=1");
      |                                           ^~~
make[2]: *** [benchmark/CMakeFiles/mapnik-benchmark-test_png_encoding2.dir/build.make:76: benchmark/CMakeFiles/mapnik-benchmark-test_png_encoding2.dir/src/test_png_encoding2.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1509: benchmark/CMakeFiles/mapnik-benchmark-test_png_encoding2.dir/all] Error 2
make: *** [Makefile:166: all] Error 2
```

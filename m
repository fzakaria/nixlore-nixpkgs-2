From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: 0.31.5 -> 0.32.0
Date: Fri, 14 Jul 2023 05:35:14 +0000
Message-ID: <241349.c1635300283@nixpkgs.nixlore.dev>
In-Reply-To: <241349@nixpkgs.nixlore.dev>
References: <241349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241349#issuecomment-1635300283
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Something pulls in very old gcc and fails the linkage against libraries that use newer gcc:
>
> ```
> -- The C compiler identification is GNU 10.4.0
> -- The CXX compiler identification is GNU 10.4.0
> ...
>        > make[2]: *** [userspace/sysdig/CMakeFiles/sysdig.dir/build.make:257: userspace/sysdig/sysdig] Error 1
>        > make[1]: *** [CMakeFiles/Makefile2:1235: userspace/sysdig/CMakeFiles/sysdig.dir/all] Error 2
>        > /nix/store/zsvpmlddl2i5mpzm031a99xfpn410m5b-binutils-2.40/bin/ld: /nix/store/qbiz0jggsvniaznpc4yxdzi12hw9jl3a-re2-2023-03-01/lib/libre2.so.10.0.0: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::reserve()@GLIBCXX_3.4.29'
>        > /nix/store/zsvpmlddl2i5mpzm031a99xfpn410m5b-binutils-2.40/bin/ld: /nix/store/w1vn9rc7pd7d1dv44c31lxkxdxy3n5mx-yaml-cpp-0.7.0/lib/libyaml-cpp.so: undefined reference to `std::__throw_bad_array_new_length()@GLIBCXX_3.4.29'
>        > /nix/store/zsvpmlddl2i5mpzm031a99xfpn410m5b-binutils-2.40/bin/ld: /nix/store/rvrr9wnb1s32qpqvdr7qbmg9swf79s13-tbb-2020.3/lib/libtbb.so.2: undefined reference to `std::__exception_ptr::exception_ptr::_M_release()@CXXABI_1.3.13'
>        > /nix/store/zsvpmlddl2i5mpzm031a99xfpn410m5b-binutils-2.40/bin/ld: /nix/store/rvrr9wnb1s32qpqvdr7qbmg9swf79s13-tbb-2020.3/lib/libtbb.so.2: undefined reference to `std::__exception_ptr::exception_ptr::_M_addref()@CXXABI_1.3.13'
>        > collect2: error: ld returned 1 exit status
>        > make[2]: *** [userspace/sysdig/CMakeFiles/csysdig.dir/build.make:339: userspace/sysdig/csysdig] Error 1
>        > make[1]: *** [CMakeFiles/Makefile2:1274: userspace/sysdig/CMakeFiles/csysdig.dir/all] Error 2
>        > make: *** [Makefile:156: all] Error 2
>        For full logs, run 'nix log /nix/store/3bz522f9pcdxz044ifzb6ffbfm8hlpc4-sysdig-0.32.0.drv'.
> ```
for you interest, there seems to be something broken with the hardened kernel cc @K900 @fabianhjr

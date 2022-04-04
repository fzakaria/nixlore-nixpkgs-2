From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_[staging]_linux.stdenv:_gcc=5F10_=E2=86=92_gcc?= =?utf-8?q?=5F11?=
Date: Mon, 04 Apr 2022 03:01:56 +0000
Message-ID: <165732.c1087058576@nixpkgs.nixlore.dev>
In-Reply-To: <165732@nixpkgs.nixlore.dev>
References: <165732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165732#issuecomment-1087058576
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected `grpc` breakage on staging to 52f8cf58a4504e5e219faebffa51033e400e3aec. Please take a look.
```
[ 98%] Building CXX object CMakeFiles/grpc++.dir/src/cpp/common/rpc_method.cc.o
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::numbers_internal::safe_strto64_base(absl::lts_20210324::string_view, long*, int)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::EndsWithIgnoreCase(absl::lts_20210324::string_view, absl::lts_20210324::string_view)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::numbers_internal::safe_strtou64_base(absl::lts_20210324::string_view, unsigned long*, int)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgpr.so.22.0.0: undefined reference to `absl::lts_20210324::Cord::GetFlatAux(absl::lts_20210324::cord_internal::CordRep*, absl::lts_20210324::string_view*)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::string_view::find_first_of(absl::lts_20210324::string_view, unsigned long) const'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::StartsWithIgnoreCase(absl::lts_20210324::string_view, absl::lts_20210324::string_view)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::optional_internal::throw_bad_optional_access()'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::numbers_internal::safe_strtou32_base(absl::lts_20210324::string_view, unsigned int*, int)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::ByString::ByString(absl::lts_20210324::string_view)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::Status::SetPayload(absl::lts_20210324::string_view, absl::lts_20210324::Cord)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::StrReplaceAll[abi:cxx11](absl::lts_20210324::string_view, std::initializer_list<std::pair<absl::lts_20210324::string_view, absl::lts_20210324::string_view> >)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::string_view::find(absl::lts_20210324::string_view, unsigned long) const'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::Base64Escape[abi:cxx11](absl::lts_20210324::string_view)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::BytesToHexString[abi:cxx11](absl::lts_20210324::string_view)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::InternalError(absl::lts_20210324::string_view)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::string_view::rfind(char, unsigned long) const'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `bool absl::lts_20210324::str_format_internal::FormatArgImpl::Dispatch<absl::lts_20210324::string_view>(absl::lts_20210324::str_format_internal::FormatArgImpl::Data, absl::lts_20210324::str_format_internal::FormatConversionSpecImpl, void*)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::ByChar::Find(absl::lts_20210324::string_view, unsigned long) const'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgpr.so.22.0.0: undefined reference to `absl::lts_20210324::CHexEscape[abi:cxx11](absl::lts_20210324::string_view)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::string_view::rfind(absl::lts_20210324::string_view, unsigned long) const'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::FailedPreconditionError(absl::lts_20210324::string_view)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::strings_internal::CatPieces[abi:cxx11](std::initializer_list<absl::lts_20210324::string_view>)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgpr.so.22.0.0: undefined reference to `absl::lts_20210324::Status::ForEachPayload(std::function<void (absl::lts_20210324::string_view, absl::lts_20210324::Cord const&)> const&) const'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgpr.so.22.0.0: undefined reference to `absl::lts_20210324::Cord::Cord(absl::lts_20210324::string_view)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::ParseTime(absl::lts_20210324::string_view, absl::lts_20210324::string_view, absl::lts_20210324::Time*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::variant_internal::ThrowBadVariantAccess()'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::InvalidArgumentError(absl::lts_20210324::string_view)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::ByString::Find(absl::lts_20210324::string_view, unsigned long) const'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::NotFoundError(absl::lts_20210324::string_view)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::UnavailableError(absl::lts_20210324::string_view)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::UnimplementedError(absl::lts_20210324::string_view)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::FormatTime[abi:cxx11](absl::lts_20210324::string_view, absl::lts_20210324::Time, absl::lts_20210324::TimeZone)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::EqualsIgnoreCase(absl::lts_20210324::string_view, absl::lts_20210324::string_view)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::Status::Status(absl::lts_20210324::StatusCode, absl::lts_20210324::string_view)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::CUnescape(absl::lts_20210324::string_view, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::Status::GetPayload(absl::lts_20210324::string_view) const'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::UnknownError(absl::lts_20210324::string_view)'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::string_view::find(char, unsigned long) const'
/nix/store/q4fj5h3wfds7v0bk718ykbr3j4y8ap5p-binutils-2.35.2/bin/ld: libgrpc.so.22.0.0: undefined reference to `absl::lts_20210324::numbers_internal::safe_strto32_base(absl::lts_20210324::string_view, int*, int)'
collect2: error: ld returned 1 exit status
make[2]: *** [CMakeFiles/gen_hpack_tables.dir/build.make:146: gen_hpack_tables] Error 1
make[1]: *** [CMakeFiles/Makefile2:641: CMakeFiles/gen_hpack_tables.dir/all] Error 2
[ 99%] Building CXX object CMakeFiles/grpc++.dir/src/cpp/common/resource_quota_cc.cc.o
[ 99%] Linking C shared library libgrpc_csharp_ext.so
[ 99%] Building CXX object CMakeFiles/grpc++.dir/src/cpp/common/core_codegen.cc.o
[ 99%] Building CXX object CMakeFiles/grpc++.dir/src/cpp/common/completion_queue_cc.cc.o
[ 99%] Building CXX object CMakeFiles/grpc++.dir/src/cpp/common/channel_filter.cc.o
[ 99%] Built target grpc_csharp_ext
[ 99%] Linking CXX shared library libgrpc++.so
[ 99%] Built target grpc++
make: *** [Makefile:136: all] Error 2
```

From: "70m6" <70m6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numcpp: init at 2.11.0
Date: Mon, 31 Jul 2023 11:27:00 +0000
Message-ID: <246209.c1658186320@nixpkgs.nixlore.dev>
In-Reply-To: <246209@nixpkgs.nixlore.dev>
References: <246209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246209#issuecomment-1658186320
X-GitHub-Login: 70m6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After adding a `cmakeFlags = ["-DBUILD_TESTS=ON"];`
I get this error:
```
[ 80%] Building CXX object test/pytest/src/CMakeFiles/NumCppPy.dir/Rotations.cpp.o
In file included from /build/source/test/pytest/src/pybind11/pybind11/cast.h:15,
                 from /build/source/test/pytest/src/pybind11/pybind11/attr.h:14,
                 from /build/source/test/pytest/src/pybind11/pybind11/detail/class.h:12,
                 from /build/source/test/pytest/src/pybind11/pybind11/pybind11.h:13,
                 from /build/source/test/pytest/src/pybind11/pybind11/complex.h:12,
                 from /build/source/test/pytest/src/BindingsIncludes.hpp:3,
                 from /build/source/test/pytest/src/Misc.cpp:1:
In static member function 'static std::pair<const void*, const pybind11::detail::type_info*> pybind11::detail::type_caster_base<type>::src_and_type(const ityp>
    inlined from 'static pybind11::handle pybind11::detail::type_caster_base<type>::cast(const itype*, pybind11::return_value_policy, pybind11::handle) [with >
    inlined from 'static pybind11::handle pybind11::detail::type_caster_base<type>::cast(const itype&, pybind11::return_value_policy, pybind11::handle) [with >
    inlined from 'pybind11::cpp_function::initialize<pybind11::class_<std::pair<nc::NdArray<unsigned int>, nc::NdArray<unsigned int> > >::def_readonly<std::pa>
    inlined from 'static constexpr pybind11::handle pybind11::cpp_function::initialize<pybind11::class_<std::pair<nc::NdArray<unsigned int>, nc::NdArray<unsig>
/build/source/test/pytest/src/pybind11/pybind11/detail/type_caster_base.h:948:49: error: using a dangling pointer to an unnamed temporary [-Werror=dangling-po>
  948 |         return type_caster_generic::src_and_type(src, cast_type, instance_type);
      |                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/test/pytest/src/pybind11/pybind11/cast.h: In static member function 'static constexpr pybind11::handle pybind11::cpp_function::initialize<pybind>
/build/source/test/pytest/src/pybind11/pybind11/cast.h:1448:51: note: unnamed temporary defined here
 1448 |         return std::forward<Func>(f)(cast_op<Args>(std::move(std::get<Is>(argcasters)))...);
      |                                      ~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In static member function 'static std::pair<const void*, const pybind11::detail::type_info*> pybind11::detail::type_caster_base<type>::src_and_type(const ityp>
    inlined from 'static pybind11::handle pybind11::detail::type_caster_base<type>::cast(const itype*, pybind11::return_value_policy, pybind11::handle) [with >
    inlined from 'static pybind11::handle pybind11::detail::type_caster_base<type>::cast(const itype&, pybind11::return_value_policy, pybind11::handle) [with >
    inlined from 'pybind11::cpp_function::initialize<pybind11::class_<std::pair<nc::NdArray<double>, nc::NdArray<double> > >::def_readonly<std::pair<nc::NdArr>
    inlined from 'static constexpr pybind11::handle pybind11::cpp_function::initialize<pybind11::class_<std::pair<nc::NdArray<double>, nc::NdArray<double> > >>
/build/source/test/pytest/src/pybind11/pybind11/detail/type_caster_base.h:948:49: error: using a dangling pointer to an unnamed temporary [-Werror=dangling-po>
  948 |         return type_caster_generic::src_and_type(src, cast_type, instance_type);
      |                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/test/pytest/src/pybind11/pybind11/cast.h: In static member function 'static constexpr pybind11::handle pybind11::cpp_function::initialize<pybind>
/build/source/test/pytest/src/pybind11/pybind11/cast.h:1448:51: note: unnamed temporary defined here
 1448 |         return std::forward<Func>(f)(cast_op<Args>(std::move(std::get<Is>(argcasters)))...);
      |                                      ~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
Is it possible to not report compiler warnings as errors?

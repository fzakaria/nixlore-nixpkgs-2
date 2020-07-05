From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsoncpp: fix generated pkg-config file
Date: Sun, 05 Jul 2020 06:17:23 +0000
Message-ID: <92307.c653847628@nixpkgs.nixlore.dev>
In-Reply-To: <92307@nixpkgs.nixlore.dev>
References: <92307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92307#issuecomment-653847628
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`install(EXPORT ...)` should support absolute install directories, the only difference I see is the following, which I would expect to work:

```patch
--- /nix/store/1krp64nddlrz0lv3nmfj0c7dlphl9lng-jsoncpp-1.9.2/lib/cmake/jsoncpp/jsoncppConfig.cmake
+++ /nix/store/37mfb95lf2nc3pvbkl4zj49d11wzs8ls-jsoncpp-1.9.2/lib/cmake/jsoncpp/jsoncppConfig.cmake
@@ -42,14 +42,14 @@
 
 
 # The installation prefix configured by this project.
-set(_IMPORT_PREFIX "/nix/store/1krp64nddlrz0lv3nmfj0c7dlphl9lng-jsoncpp-1.9.2")
+set(_IMPORT_PREFIX "/nix/store/37mfb95lf2nc3pvbkl4zj49d11wzs8ls-jsoncpp-1.9.2")
 
 # Create imported target jsoncpp_lib
 add_library(jsoncpp_lib SHARED IMPORTED)
 
 set_target_properties(jsoncpp_lib PROPERTIES
   INTERFACE_COMPILE_FEATURES "cxx_std_11;cxx_auto_type;cxx_decltype;cxx_default_function_template_args;cxx_defaulted_functions;cxx_delegating_constructors;cxx_enum_forward_declarations;cxx_explicit_conversions;cxx_extended_friend_declarations;cxx_extern_templates;cxx_final;cxx_lambdas;cxx_long_long_type;cxx_nullptr;cxx_override;cxx_range_for;cxx_raw_string_literals;cxx_right_angle_brackets;cxx_rvalue_references;cxx_static_assert;cxx_strong_enums;cxx_trailing_return_types;cxx_uniform_initialization;cxx_variadic_macros;cxx_variadic_templates"
-  INTERFACE_INCLUDE_DIRECTORIES "/nix/store/1krp64nddlrz0lv3nmfj0c7dlphl9lng-jsoncpp-1.9.2/include"
+  INTERFACE_INCLUDE_DIRECTORIES "${_IMPORT_PREFIX}/include"
 )
 
 # Load information for each installed configuration.
```

Where are you seeing the error?

-----

Now there is actually an issue with the `.pc` file generation but that should be fixed as described in https://github.com/jtojnar/cmake-snips#concatenating-paths-when-building-pkg-config-files.

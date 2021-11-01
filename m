From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Mon, 01 Nov 2021 07:12:15 +0000
Message-ID: <141883.rc739997769@nixpkgs.nixlore.dev>
In-Reply-To: <141883.rc735003485@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.rc735003485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r739997769
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -0,0 +1,451 @@
> [...]
> +    set -o xtrace # debug
> +
> +    # debug
> +    echo "postInstall: pwd = $(pwd)"
> +    echo "postInstall: find mkspecs"
> +    find mkspecs
> +    echo "postInstall: find build/mkspecs"
> +    find build/mkspecs

> the correct way to find the interpreter in a Nix build is `cat $NIX_CC/nix-support/dynamic-linker`

edit: yepp ...
```diff
--- a/src/corelib/CMakeLists.txt
+++ b/src/corelib/CMakeLists.txt
@@ -334,7 +334,7 @@ set_property(TARGET Core APPEND PROPERTY
 # Find ELF interpreter and define a macro for that:
 if (LINUX AND NOT CMAKE_CROSSCOMPILING AND BUILD_SHARED_LIBS)
     if (NOT DEFINED ELF_INTERPRETER)
-        execute_process(COMMAND ${CMAKE_COMMAND} -E env LC_ALL=C readelf -l /bin/ls
+        execute_process(COMMAND ${CMAKE_COMMAND} -E env LC_ALL=C readelf -l $(which ls)
                         RESULT_VARIABLE readelf_ok
                         OUTPUT_VARIABLE readelf_output
                        )
```
more context from https://code.qt.io/cgit/qt/qtbase.git/tree/src/corelib/CMakeLists.txt#n336
```cmake
# Find ELF interpreter and define a macro for that:
if (LINUX AND NOT CMAKE_CROSSCOMPILING AND BUILD_SHARED_LIBS)
    if (NOT DEFINED ELF_INTERPRETER)
        execute_process(COMMAND ${CMAKE_COMMAND} -E env LC_ALL=C readelf -l /bin/ls
                        RESULT_VARIABLE readelf_ok
                        OUTPUT_VARIABLE readelf_output
                       )
        if ("${readelf_ok}" STREQUAL "0"
                AND "${readelf_output}" MATCHES "program interpreter: (.*)]")
            set(ELF_INTERPRETER "${CMAKE_MATCH_1}" CACHE INTERNAL "ELF interpreter location")
        else()
            set(ELF_INTERPRETER "" CACHE INTERNAL "ELF interpreter location")
        endif()
    endif()
    if (ELF_INTERPRETER)
        target_link_options(Core PRIVATE "-Wl,-e,qt_core_boilerplate")
        target_compile_definitions(Core PRIVATE ELF_INTERPRETER="${ELF_INTERPRETER}")
    endif()
endif()
# special case end
```
so cmake calls `LC_ALL=C readelf -l $(which ls) | grep "program interpreter"`

you mean this patch?
```diff
-  readelf -l /bin/ls
+  readelf -l $(which ls)

-  /bin/pwd
+  pwd
```
how is `ld-linux.so` relevant here?

> Is it worth it to upstream such a trivial patch

yepp, cos its an upstream bug : )
calls like `/bin/pwd`, `/bin/ls`, `/bin/rm` are not portable, and not needed in shell scripts
but no worry, thats not the reason why my draft is moving slow ...

currently, im splitting buildPhase and installPhase into 2 derivations
since buildPhase takes 2 hours (on my machine) and installPhase takes like 2 minutes ...
so debugging the installPhase is a terrible feedback loop
i hope i can generalize this build/install splitting for other large builds.
once the installPhase is working, the splitting can be disabled

with the `ninja` build tool, this is a challenge,
cos ninja validates files and paths before install (on failure calls `rerun_cmake`),
and i have to patch file times (and maybe checksums) ...
this should be easier with `cmake` (but its slower than ninja, so they say)

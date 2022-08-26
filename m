From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromiumBeta: Fix errors due to incompatible Wayland headers
Date: Fri, 26 Aug 2022 22:40:58 +0000
Message-ID: <188440.c1229018830@nixpkgs.nixlore.dev>
In-Reply-To: <188440@nixpkgs.nixlore.dev>
References: <188440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188440#issuecomment-1229018830
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The full build failure for documentation purposes:
```
building
ninja: Entering directory `out/Release'
[1919/1919] LINK ./mksnapshot.stampmksnapshot.stamptampore.oKorm_v8.oKK)fault)
ninja: Entering directory `out/Release'
[3/3] LINK ./chrome_sandboxome_sandbox/sandbox.o_linux.o
ninja: Entering directory `out/Release'
[4314/51173] CXX obj/third_party/angle/angle_gpu_info_util/SystemInfo_vulkan.ooups.stampoolchain/linux/unbundle:default)[K[K)[K)K[KKlt)efault)tion_guide/optimization_guide_internals/resources/optimization_guide_internals.mojom-webui.js
FAILED: obj/third_party/angle/angle_gpu_info_util/SystemInfo_vulkan.o
clang++ -MMD -MF obj/third_party/angle/angle_gpu_info_util/SystemInfo_vulkan.o.d -DGPU_INFO_USE_X11 -DGPU_INFO_USE_LIBPCI -DUSE_UDEV -DUSE_AURA=1 -DUSE_GLIB=1 -DUSE_OZONE=1 -DOFFICIAL_BUILD -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D_FORTIFY_SOURCE=2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -DNO_UNWIND_TABLES -D_GNU_SOURCE -DCR_CLANG_REVISION=\"llvmorg-15-init-15652-g89a99ec9-1\" -D_LIBCPP_ABI_NAMESPACE=Cr -D_LIBCPP_ABI_VERSION=2 -D_LIBCPP_ASSERTIONS_DISABLE_ASSUME -D_LIBCPP_DISABLE_VISIBILITY_ANNOTATIONS -D_LIBCXXABI_DISABLE_VISIBILITY_ANNOTATIONS -D_LIBCPP_ENABLE_NODISCARD -DCR_LIBCXX_REVISION=88bf4070487fbe9020697a2281743b91e5e29bef -DNDEBUG -DNVALGRIND -DDYNAMIC_ANNOTATIONS_ENABLED=0 -DANGLE_VMA_VERSION=2003000 -DANGLE_IS_LINUX -DANGLE_ENABLE_SHARE_CONTEXT_LOCK=1 -DANGLE_USE_VULKAN_DISPLAY -DANGLE_USE_X11 -DANGLE_USE_WAYLAND -DANGLE_VULKAN_DISPLAY_MODE_HEADLESS -DANGLE_DELEGATE_WORKERS -DANGLE_ENABLE_OPENGL -DANGLE_ENABLE_OPENGL_DESKTOP -DANGLE_ENABLE_OPENGL_NULL -DANGLE_ENABLE_VULKAN -DANGLE_ENABLE_SWIFTSHADER -DANGLE_USE_CUSTOM_VULKAN_OUTSIDE_RENDER_PASS_CMD_BUFFERS=1 -DANGLE_USE_CUSTOM_VULKAN_RENDER_PASS_CMD_BUFFERS=1 -DANGLE_USE_ABSEIL -DABSL_ALLOCATOR_NOTHROW=1 -DVK_USE_PLATFORM_XCB_KHR -DVK_USE_PLATFORM_WAYLAND_KHR -DANGLE_USE_CUSTOM_LIBVULKAN -DANGLE_SHARED_LIBVULKAN=1 -I../../buildtools/third_party/libc++ -I../../third_party/angle/include -I../../third_party/angle/src -I../../third_party/angle/src/third_party/khronos -I../../third_party/angle/src/common/third_party/base -I../../third_party/abseil-cpp -I../../third_party/wayland/src/egl -I../../third_party/wayland/src/src -I../../third_party/vulkan-deps/vulkan-headers/src/include -I../../third_party/angle/src/third_party/volk -Wall -Wextra -Wimplicit-fallthrough -Wunreachable-code-aggressive -Wthread-safety -Wno-missing-field-initializers -Wno-unused-parameter -Wloop-analysis -Wno-unneeded-internal-declaration -Wenum-compare-conditional -Wno-psabi -Wno-ignored-pragma-optimize -Wno-unqualified-std-cast-call -Wshadow -fno-delete-null-pointer-checks -fno-ident -fno-strict-aliasing --param=ssp-buffer-size=4 -fstack-protector -fno-unwind-tables -fno-asynchronous-unwind-tables -fPIC -pthread -fcolor-diagnostics -fmerge-all-constants -fcrash-diagnostics-dir=../../tools/clang/crashreports -mllvm -instcombine-lower-dbg-declare=0 -ffp-contract=off -flto=thin -fsplit-lto-unit -fwhole-program-vtables -fcomplete-member-pointers -m64 -msse3 -ffile-compilation-dir=. -no-canonical-prefixes -ftrivial-auto-var-init=pattern -O2 -fdata-sections -ffunction-sections -fno-unique-section-names -fno-omit-frame-pointer -g0 -fsanitize=cfi-vcall -fsanitize-ignorelist=../../tools/cfi/ignores.txt -fsanitize=cfi-icall -fvisibility=hidden -Wheader-hygiene -Wstring-conversion -Wtautological-overlap-compare -Wexit-time-destructors -Wglobal-constructors -Wbad-function-cast -Wconditional-uninitialized -Wextra-semi-stmt -Wfloat-conversion -Winconsistent-missing-destructor-override -Wmissing-field-initializers -Wnewline-eof -Wnon-virtual-dtor -Wredundant-parens -Wreturn-std-move -Wshadow -Wshadow-field -Wtautological-type-limit-compare -Wundefined-reinterpret-cast -Wunneeded-internal-declaration -Wunused-but-set-variable -Wsuggest-destructor-override -Wsuggest-override -Wparentheses -Wrange-loop-analysis -Wstrict-prototypes -Wunreachable-code-aggressive -Wshorten-64-to-32 -std=c++17 -Wno-trigraphs -fno-exceptions -fno-rtti -nostdinc++ -isystem../../buildtools/third_party/libc++/trunk/include -isystem../../buildtools/third_party/libc++abi/trunk/include -fvisibility-inlines-hidden -c ../../third_party/angle/src/gpu_info_util/SystemInfo_vulkan.cpp -o obj/third_party/angle/angle_gpu_info_util/SystemInfo_vulkan.o
In file included from ../../third_party/angle/src/gpu_info_util/SystemInfo_vulkan.cpp:10:
In file included from ../../third_party/angle/src/gpu_info_util/SystemInfo_vulkan.h:12:
In file included from ../../third_party/angle/src/common/vulkan/vulkan_icd.h:15:
In file included from ../../third_party/angle/src/common/vulkan/vk_headers.h:14:
In file included from ../../third_party/angle/src/third_party/volk/volk.h:50:
In file included from ../../third_party/vulkan-deps/vulkan-headers/src/include/vulkan/vulkan.h:41:
In file included from ../../third_party/wayland/src/src/wayland-client.h:40:
/nix/store/an42rhwn6ck2nix6caikrr4rvizknjhh-wayland-1.21.0-dev/include/wayland-client-protocol.h:1040:13: error: use of undeclared identifier 'wl_proxy_marshal_flags'
        callback = wl_proxy_marshal_flags((struct wl_proxy *) wl_display,
                   ^
/nix/store/an42rhwn6ck2nix6caikrr4rvizknjhh-wayland-1.21.0-dev/include/wayland-client-protocol.h:1064:13: error: use of undeclared identifier 'wl_proxy_marshal_flags'
        registry = wl_proxy_marshal_flags((struct wl_proxy *) wl_display,
                   ^
/nix/store/an42rhwn6ck2nix6caikrr4rvizknjhh-wayland-1.21.0-dev/include/wayland-client-protocol.h:1177:7: error: use of undeclared identifier 'wl_proxy_marshal_flags'
        id = wl_proxy_marshal_flags((struct wl_proxy *) wl_registry,
             ^
/nix/store/an42rhwn6ck2nix6caikrr4rvizknjhh-wayland-1.21.0-dev/include/wayland-client-protocol.h:1293:7: error: use of undeclared identifier 'wl_proxy_marshal_flags'
        id = wl_proxy_marshal_flags((struct wl_proxy *) wl_compositor,
             ^
/nix/store/an42rhwn6ck2nix6caikrr4rvizknjhh-wayland-1.21.0-dev/include/wayland-client-protocol.h:1309:7: error: use of undeclared identifier 'wl_proxy_marshal_flags'
        id = wl_proxy_marshal_flags((struct wl_proxy *) wl_compositor,
             ^
/nix/store/an42rhwn6ck2nix6caikrr4rvizknjhh-wayland-1.21.0-dev/include/wayland-client-protocol.h:1373:7: error: use of undeclared identifier 'wl_proxy_marshal_flags'
        id = wl_proxy_marshal_flags((struct wl_proxy *) wl_shm_pool,
             ^
/nix/store/an42rhwn6ck2nix6caikrr4rvizknjhh-wayland-1.21.0-dev/include/wayland-client-protocol.h:1392:87: error: use of undeclared identifier 'WL_MARSHAL_FLAG_DESTROY'
                         WL_SHM_POOL_DESTROY, NULL, wl_proxy_get_version((struct wl_proxy *) wl_shm_pool), WL_MARSHAL_FLAG_DESTROY);
                                                                                                           ^
/nix/store/an42rhwn6ck2nix6caikrr4rvizknjhh-wayland-1.21.0-dev/include/wayland-client-protocol.h:1412:2: error: use of undeclared identifier 'wl_proxy_marshal_flags'
        wl_proxy_marshal_flags((struct wl_proxy *) wl_shm_pool,
        ^
/nix/store/an42rhwn6ck2nix6caikrr4rvizknjhh-wayland-1.21.0-dev/include/wayland-client-protocol.h:1940:7: error: use of undeclared identifier 'wl_proxy_marshal_flags'
        id = wl_proxy_marshal_flags((struct wl_proxy *) wl_shm,
             ^
/nix/store/an42rhwn6ck2nix6caikrr4rvizknjhh-wayland-1.21.0-dev/include/wayland-client-protocol.h:2026:83: error: use of undeclared identifier 'WL_MARSHAL_FLAG_DESTROY'
                         WL_BUFFER_DESTROY, NULL, wl_proxy_get_version((struct wl_proxy *) wl_buffer), WL_MARSHAL_FLAG_DESTROY);
                                                                                                       ^
/nix/store/an42rhwn6ck2nix6caikrr4rvizknjhh-wayland-1.21.0-dev/include/wayland-client-protocol.h:2219:2: error: use of undeclared identifier 'wl_proxy_marshal_flags'
        wl_proxy_marshal_flags((struct wl_proxy *) wl_data_offer,
        ^
/nix/store/an42rhwn6ck2nix6caikrr4rvizknjhh-wayland-1.21.0-dev/include/wayland-client-protocol.h:2245:2: error: use of undeclared identifier 'wl_proxy_marshal_flags'
        wl_proxy_marshal_flags((struct wl_proxy *) wl_data_offer,
        ^
/nix/store/an42rhwn6ck2nix6caikrr4rvizknjhh-wayland-1.21.0-dev/include/wayland-client-protocol.h:2258:91: error: use of undeclared identifier 'WL_MARSHAL_FLAG_DESTROY'
                         WL_DATA_OFFER_DESTROY, NULL, wl_proxy_get_version((struct wl_proxy *) wl_data_offer), WL_MARSHAL_FLAG_DESTROY);
                                                                                                               ^
/nix/store/an42rhwn6ck2nix6caikrr4rvizknjhh-wayland-1.21.0-dev/include/wayland-client-protocol.h:2282:2: error: use of undeclared identifier 'wl_proxy_marshal_flags'
        wl_proxy_marshal_flags((struct wl_proxy *) wl_data_offer,
        ^
/nix/store/an42rhwn6ck2nix6caikrr4rvizknjhh-wayland-1.21.0-dev/include/wayland-client-protocol.h:2324:2: error: use of undeclared identifier 'wl_proxy_marshal_flags'
        wl_proxy_marshal_flags((struct wl_proxy *) wl_data_offer,
        ^
/nix/store/an42rhwn6ck2nix6caikrr4rvizknjhh-wayland-1.21.0-dev/include/wayland-client-protocol.h:2549:2: error: use of undeclared identifier 'wl_proxy_marshal_flags'
        wl_proxy_marshal_flags((struct wl_proxy *) wl_data_source,
        ^
/nix/store/an42rhwn6ck2nix6caikrr4rvizknjhh-wayland-1.21.0-dev/include/wayland-client-protocol.h:2562:93: error: use of undeclared identifier 'WL_MARSHAL_FLAG_DESTROY'
                         WL_DATA_SOURCE_DESTROY, NULL, wl_proxy_get_version((struct wl_proxy *) wl_data_source), WL_MARSHAL_FLAG_DESTROY);
                                                                                                                 ^
/nix/store/an42rhwn6ck2nix6caikrr4rvizknjhh-wayland-1.21.0-dev/include/wayland-client-protocol.h:2585:2: error: use of undeclared identifier 'wl_proxy_marshal_flags'
        wl_proxy_marshal_flags((struct wl_proxy *) wl_data_source,
        ^
/nix/store/an42rhwn6ck2nix6caikrr4rvizknjhh-wayland-1.21.0-dev/include/wayland-client-protocol.h:2820:2: error: use of undeclared identifier 'wl_proxy_marshal_flags'
        wl_proxy_marshal_flags((struct wl_proxy *) wl_data_device,
        ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
[4317/51173] CXX obj/third_party/angle/angle_common/PackedEGLEnums_autogen.o
ninja: build stopped: subcommand failed.
```

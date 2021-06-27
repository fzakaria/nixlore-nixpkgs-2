From: "Andrew Bueide" <andrew@abueide.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Add godot4 package (copied & fixed for godot4 from godot package)
Date: Sun, 27 Jun 2021 06:27:18 +0000
Message-ID: <128279.patch.1b1d5826ae83@nixpkgs.nixlore.dev>
In-Reply-To: <128279@nixpkgs.nixlore.dev>
References: <128279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128279/commits/1b1d5826ae83576c5c70b9453901e40257c87bc8
X-GitHub-Login: abueide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/godot/pkg_config_additions.patch    |   1 -
 pkgs/development/tools/godot4/default.nix     |  71 +++
 pkgs/development/tools/godot4/detect.py       | 436 ++++++++++++++++++
 .../godot4/dont_clobber_environment.patch     |  19 +
 .../tools/godot4/export-templates.nix         |  17 +
 pkgs/development/tools/godot4/headless.nix    |  18 +
 .../tools/godot4/pkg_config_additions.patch   |  30 ++
 pkgs/development/tools/godot4/server.nix      |  18 +
 pkgs/top-level/all-packages.nix               |   2 +
 9 files changed, 611 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tools/godot4/default.nix
 create mode 100644 pkgs/development/tools/godot4/detect.py
 create mode 100644 pkgs/development/tools/godot4/dont_clobber_environment.patch
 create mode 100644 pkgs/development/tools/godot4/export-templates.nix
 create mode 100644 pkgs/development/tools/godot4/headless.nix
 create mode 100644 pkgs/development/tools/godot4/pkg_config_additions.patch
 create mode 100644 pkgs/development/tools/godot4/server.nix

diff --git a/pkgs/development/tools/godot/pkg_config_additions.patch b/pkgs/development/tools/godot/pkg_config_additions.patch
index f5ab667f1808..c99eb52437d2 100644
--- a/pkgs/development/tools/godot/pkg_config_additions.patch
+++ b/pkgs/development/tools/godot/pkg_config_additions.patch
@@ -1,5 +1,4 @@
 diff --git a/platform/x11/detect.py b/platform/x11/detect.py
-index 91652aad55..d12389f9f2 100644
 --- a/platform/x11/detect.py
 +++ b/platform/x11/detect.py
 @@ -218,6 +218,11 @@ def configure(env):
diff --git a/pkgs/development/tools/godot4/default.nix b/pkgs/development/tools/godot4/default.nix
new file mode 100644
index 000000000000..59f04a36ccf5
--- /dev/null
+++ b/pkgs/development/tools/godot4/default.nix
@@ -0,0 +1,71 @@
+{ stdenv, lib, fetchFromGitHub, scons, pkg-config, udev, libX11
+, libXcursor , libXinerama, libXrandr, libXrender, libpulseaudio
+, libXi, libXext, libXfixes, freetype, openssl
+, alsa-lib, libGLU, zlib, yasm
+, withUdev ? true
+}:
+
+let
+  options = {
+    touch = libXi != null;
+    pulseaudio = false;
+    udev = withUdev;
+  };
+in stdenv.mkDerivation rec {
+  pname = "godot4";
+  version = "4.0-dev";
+
+  src = fetchFromGitHub {
+    owner  = "godotengine";
+    repo   = "godot";
+    rev    = "92f75046378a63b46946e8acbd7c224f027ebfa5";
+    sha256 = "sha256:02w5l0vdgk5b8frwkf73dl2gxwhynaq9n6bxkwqhylahv8q59wn9";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    scons udev libX11 libXcursor libXinerama libXrandr libXrender
+    libXi libXext libXfixes freetype openssl alsa-lib libpulseaudio
+    libGLU zlib yasm
+  ];
+
+  patches = [
+    ./pkg_config_additions.patch
+    ./dont_clobber_environment.patch
+  ];
+
+  enableParallelBuilding = true;
+
+  sconsFlags = "target=release_debug platform=x11";
+  preConfigure = ''
+    sconsFlags+=" ${lib.concatStringsSep " " (lib.mapAttrsToList (k: v: "${k}=${builtins.toJSON v}") options)}"
+  '';
+
+  outputs = [ "out" "dev" "man" ];
+
+  installPhase = ''
+    mkdir -p "$out/bin"
+    cp bin/godot.* $out/bin/godot
+
+    mkdir "$dev"
+    cp -r modules/gdnative/include $dev
+
+    mkdir -p "$man/share/man/man6"
+    cp misc/dist/linux/godot.6 "$man/share/man/man6/"
+
+    mkdir -p "$out"/share/{applications,icons/hicolor/scalable/apps}
+    cp misc/dist/linux/org.godotengine.Godot.desktop "$out/share/applications/"
+    cp icon.svg "$out/share/icons/hicolor/scalable/apps/godot.svg"
+    cp icon.png "$out/share/icons/godot.png"
+    substituteInPlace "$out/share/applications/org.godotengine.Godot.desktop" \
+      --replace "Exec=godot" "Exec=$out/bin/godot"
+  '';
+
+  meta = with lib; {
+    homepage    = "https://godotengine.org";
+    description = "Free and Open Source 2D and 3D game engine";
+    license     = licenses.mit;
+    platforms   = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with maintainers; [ abueide twey ];
+  };
+}
diff --git a/pkgs/development/tools/godot4/detect.py b/pkgs/development/tools/godot4/detect.py
new file mode 100644
index 000000000000..c96dd5cac811
--- /dev/null
+++ b/pkgs/development/tools/godot4/detect.py
@@ -0,0 +1,436 @@
+import os
+import platform
+import sys
+
+
+def is_active():
+    return True
+
+
+def get_name():
+    return "LinuxBSD"
+
+
+def can_build():
+    if os.name != "posix" or sys.platform == "darwin":
+        return False
+
+    # Check the minimal dependencies
+    x11_error = os.system("pkg-config --version > /dev/null")
+    if x11_error:
+        return False
+
+    x11_error = os.system("pkg-config x11 --modversion > /dev/null ")
+    if x11_error:
+        return False
+
+    x11_error = os.system("pkg-config xcursor --modversion > /dev/null ")
+    if x11_error:
+        print("xcursor not found.. x11 disabled.")
+        return False
+
+    x11_error = os.system("pkg-config xinerama --modversion > /dev/null ")
+    if x11_error:
+        print("xinerama not found.. x11 disabled.")
+        return False
+
+    x11_error = os.system("pkg-config xext --modversion > /dev/null ")
+    if x11_error:
+        print("xext not found.. x11 disabled.")
+        return False
+
+    x11_error = os.system("pkg-config xrandr --modversion > /dev/null ")
+    if x11_error:
+        print("xrandr not found.. x11 disabled.")
+        return False
+
+    x11_error = os.system("pkg-config xrender --modversion > /dev/null ")
+    if x11_error:
+        print("xrender not found.. x11 disabled.")
+        return False
+
+    x11_error = os.system("pkg-config xi --modversion > /dev/null ")
+    if x11_error:
+        print("xi not found.. Aborting.")
+        return False
+
+    return True
+
+
+def get_opts():
+    from SCons.Variables import BoolVariable, EnumVariable
+
+    return [
+        BoolVariable("use_llvm", "Use the LLVM compiler", False),
+        BoolVariable("use_lld", "Use the LLD linker", False),
+        BoolVariable("use_thinlto", "Use ThinLTO", False),
+        BoolVariable("use_static_cpp", "Link libgcc and libstdc++ statically for better portability", True),
+        BoolVariable("use_coverage", "Test Godot coverage", False),
+        BoolVariable("use_ubsan", "Use LLVM/GCC compiler undefined behavior sanitizer (UBSAN)", False),
+        BoolVariable("use_asan", "Use LLVM/GCC compiler address sanitizer (ASAN)", False),
+        BoolVariable("use_lsan", "Use LLVM/GCC compiler leak sanitizer (LSAN)", False),
+        BoolVariable("use_tsan", "Use LLVM/GCC compiler thread sanitizer (TSAN)", False),
+        BoolVariable("use_msan", "Use LLVM compiler memory sanitizer (MSAN)", False),
+        BoolVariable("pulseaudio", "Detect and use PulseAudio", True),
+        BoolVariable("udev", "Use udev for gamepad connection callbacks", True),
+        BoolVariable("x11", "Enable X11 display", True),
+        BoolVariable("debug_symbols", "Add debugging symbols to release/release_debug builds", True),
+        BoolVariable("separate_debug_symbols", "Create a separate file containing debugging symbols", False),
+        BoolVariable("touch", "Enable touch events", True),
+        BoolVariable("execinfo", "Use libexecinfo on systems where glibc is not available", False),
+    ]
+
+
+def get_flags():
+    return []
+
+
+def configure(env):
+    ## Build type
+
+    if env["target"] == "release":
+        if env["optimize"] == "speed":  # optimize for speed (default)
+            env.Prepend(CCFLAGS=["-O3"])
+        elif env["optimize"] == "size":  # optimize for size
+            env.Prepend(CCFLAGS=["-Os"])
+
+        if env["debug_symbols"]:
+            env.Prepend(CCFLAGS=["-g2"])
+
+    elif env["target"] == "release_debug":
+        if env["optimize"] == "speed":  # optimize for speed (default)
+            env.Prepend(CCFLAGS=["-O2"])
+        elif env["optimize"] == "size":  # optimize for size
+            env.Prepend(CCFLAGS=["-Os"])
+        env.Prepend(CPPDEFINES=["DEBUG_ENABLED"])
+
+        if env["debug_symbols"]:
+            env.Prepend(CCFLAGS=["-g2"])
+
+    elif env["target"] == "debug":
+        env.Prepend(CCFLAGS=["-g3"])
+        env.Prepend(CPPDEFINES=["DEBUG_ENABLED"])
+        env.Append(LINKFLAGS=["-rdynamic"])
+
+    ## Architecture
+
+    is64 = sys.maxsize > 2 ** 32
+    if env["bits"] == "default":
+        env["bits"] = "64" if is64 else "32"
+
+    ## Compiler configuration
+
+    if "CXX" in env and "clang" in os.path.basename(env["CXX"]):
+        # Convenience check to enforce the use_llvm overrides when CXX is clang(++)
+        env["use_llvm"] = True
+
+    if env["use_llvm"]:
+        if "clang++" not in os.path.basename(env["CXX"]):
+            env["CC"] = "clang"
+            env["CXX"] = "clang++"
+        env.extra_suffix = ".llvm" + env.extra_suffix
+
+    if env["use_lld"]:
+        if env["use_llvm"]:
+            env.Append(LINKFLAGS=["-fuse-ld=lld"])
+            if env["use_thinlto"]:
+                # A convenience so you don't need to write use_lto too when using SCons
+                env["use_lto"] = True
+        else:
+            print("Using LLD with GCC is not supported yet, try compiling with 'use_llvm=yes'.")
+            sys.exit(255)
+
+    if env["use_coverage"]:
+        env.Append(CCFLAGS=["-ftest-coverage", "-fprofile-arcs"])
+        env.Append(LINKFLAGS=["-ftest-coverage", "-fprofile-arcs"])
+
+    if env["use_ubsan"] or env["use_asan"] or env["use_lsan"] or env["use_tsan"] or env["use_msan"]:
+        env.extra_suffix += "s"
+
+        if env["use_ubsan"]:
+            env.Append(
+                CCFLAGS=[
+                    "-fsanitize=undefined,shift,shift-exponent,integer-divide-by-zero,unreachable,vla-bound,null,return,signed-integer-overflow,bounds,float-divide-by-zero,float-cast-overflow,nonnull-attribute,returns-nonnull-attribute,bool,enum,vptr,pointer-overflow,builtin"
+                ]
+            )
+            env.Append(LINKFLAGS=["-fsanitize=undefined"])
+            if env["use_llvm"]:
+                env.Append(
+                    CCFLAGS=[
+                        "-fsanitize=nullability-return,nullability-arg,function,nullability-assign,implicit-integer-sign-change"
+                    ]
+                )
+            else:
+                env.Append(CCFLAGS=["-fsanitize=bounds-strict"])
+
+        if env["use_asan"]:
+            env.Append(CCFLAGS=["-fsanitize=address,pointer-subtract,pointer-compare"])
+            env.Append(LINKFLAGS=["-fsanitize=address"])
+
+        if env["use_lsan"]:
+            env.Append(CCFLAGS=["-fsanitize=leak"])
+            env.Append(LINKFLAGS=["-fsanitize=leak"])
+
+        if env["use_tsan"]:
+            env.Append(CCFLAGS=["-fsanitize=thread"])
+            env.Append(LINKFLAGS=["-fsanitize=thread"])
+
+        if env["use_msan"] and env["use_llvm"]:
+            env.Append(CCFLAGS=["-fsanitize=memory"])
+            env.Append(CCFLAGS=["-fsanitize-memory-track-origins"])
+            env.Append(CCFLAGS=["-fsanitize-recover=memory"])
+            env.Append(LINKFLAGS=["-fsanitize=memory"])
+
+    if env["use_lto"]:
+        if not env["use_llvm"] and env.GetOption("num_jobs") > 1:
+            env.Append(CCFLAGS=["-flto"])
+            env.Append(LINKFLAGS=["-flto=" + str(env.GetOption("num_jobs"))])
+        else:
+            if env["use_lld"] and env["use_thinlto"]:
+                env.Append(CCFLAGS=["-flto=thin"])
+                env.Append(LINKFLAGS=["-flto=thin"])
+            else:
+                env.Append(CCFLAGS=["-flto"])
+                env.Append(LINKFLAGS=["-flto"])
+
+        if not env["use_llvm"]:
+            env["RANLIB"] = "gcc-ranlib"
+            env["AR"] = "gcc-ar"
+
+    env.Append(CCFLAGS=["-pipe"])
+    env.Append(LINKFLAGS=["-pipe"])
+
+    # -fpie and -no-pie is supported on GCC 6+ and Clang 4+, both below our
+    # minimal requirements.
+    env.Append(CCFLAGS=["-fpie"])
+    env.Append(LINKFLAGS=["-no-pie"])
+
+    ## Dependencies
+
+    env.ParseConfig("pkg-config x11 --cflags --libs")
+    env.ParseConfig("pkg-config xcursor --cflags --libs")
+    env.ParseConfig("pkg-config xinerama --cflags --libs")
+    env.ParseConfig("pkg-config xext --cflags --libs")
+    env.ParseConfig("pkg-config xrandr --cflags --libs")
+    env.ParseConfig("pkg-config xrender --cflags --libs")
+    env.ParseConfig("pkg-config xi --cflags --libs")
+    env.ParseConfig("pkg-config xfixes --cflags --libs")
+    env.ParseConfig("pkg-config glu --cflags --libs")
+    env.ParseConfig("pkg-config zlib --cflags --libs")
+
+    if env["touch"]:
+        env.Append(CPPDEFINES=["TOUCH_ENABLED"])
+
+    # FIXME: Check for existence of the libs before parsing their flags with pkg-config
+
+    # freetype depends on libpng and zlib, so bundling one of them while keeping others
+    # as shared libraries leads to weird issues
+    if (
+        env["builtin_freetype"]
+        or env["builtin_libpng"]
+        or env["builtin_zlib"]
+        or env["builtin_graphite"]
+        or env["builtin_harfbuzz"]
+    ):
+        env["builtin_freetype"] = True
+        env["builtin_libpng"] = True
+        env["builtin_zlib"] = True
+        env["builtin_graphite"] = True
+        env["builtin_harfbuzz"] = True
+
+    if not env["builtin_freetype"]:
+        env.ParseConfig("pkg-config freetype2 --cflags --libs")
+
+    if not env["builtin_graphite"]:
+        env.ParseConfig("pkg-config graphite2 --cflags --libs")
+
+    if not env["builtin_icu"]:
+        env.ParseConfig("pkg-config icu-uc --cflags --libs")
+
+    if not env["builtin_harfbuzz"]:
+        env.ParseConfig("pkg-config harfbuzz harfbuzz-icu --cflags --libs")
+
+    if not env["builtin_libpng"]:
+        env.ParseConfig("pkg-config libpng16 --cflags --libs")
+
+    if not env["builtin_bullet"]:
+        # We need at least version 2.90
+        min_bullet_version = "2.90"
+
+        import subprocess
+
+        bullet_version = subprocess.check_output(["pkg-config", "bullet", "--modversion"]).strip()
+        if str(bullet_version) < min_bullet_version:
+            # Abort as system bullet was requested but too old
+            print(
+                "Bullet: System version {0} does not match minimal requirements ({1}). Aborting.".format(
+                    bullet_version, min_bullet_version
+                )
+            )
+            sys.exit(255)
+        env.ParseConfig("pkg-config bullet --cflags --libs")
+
+    if False:  # not env['builtin_assimp']:
+        # FIXME: Add min version check
+        env.ParseConfig("pkg-config assimp --cflags --libs")
+
+    if not env["builtin_enet"]:
+        env.ParseConfig("pkg-config libenet --cflags --libs")
+
+    if not env["builtin_squish"]:
+        env.ParseConfig("pkg-config libsquish --cflags --libs")
+
+    if not env["builtin_zstd"]:
+        env.ParseConfig("pkg-config libzstd --cflags --libs")
+
+    # Sound and video libraries
+    # Keep the order as it triggers chained dependencies (ogg needed by others, etc.)
+
+    if not env["builtin_libtheora"]:
+        env["builtin_libogg"] = False  # Needed to link against system libtheora
+        env["builtin_libvorbis"] = False  # Needed to link against system libtheora
+        env.ParseConfig("pkg-config theora theoradec --cflags --libs")
+    else:
+        list_of_x86 = ["x86_64", "x86", "i386", "i586"]
+        if any(platform.machine() in s for s in list_of_x86):
+            env["x86_libtheora_opt_gcc"] = True
+
+    if not env["builtin_libvpx"]:
+        env.ParseConfig("pkg-config vpx --cflags --libs")
+
+    if not env["builtin_libvorbis"]:
+        env["builtin_libogg"] = False  # Needed to link against system libvorbis
+        env.ParseConfig("pkg-config vorbis vorbisfile --cflags --libs")
+
+    if not env["builtin_opus"]:
+        env["builtin_libogg"] = False  # Needed to link against system opus
+        env.ParseConfig("pkg-config opus opusfile --cflags --libs")
+
+    if not env["builtin_libogg"]:
+        env.ParseConfig("pkg-config ogg --cflags --libs")
+
+    if not env["builtin_libwebp"]:
+        env.ParseConfig("pkg-config libwebp --cflags --libs")
+
+    if not env["builtin_mbedtls"]:
+        # mbedTLS does not provide a pkgconfig config yet. See https://github.com/ARMmbed/mbedtls/issues/228
+        env.Append(LIBS=["mbedtls", "mbedcrypto", "mbedx509"])
+
+    if not env["builtin_wslay"]:
+        env.ParseConfig("pkg-config libwslay --cflags --libs")
+
+    if not env["builtin_miniupnpc"]:
+        # No pkgconfig file so far, hardcode default paths.
+        env.Prepend(CPPPATH=["/usr/include/miniupnpc"])
+        env.Append(LIBS=["miniupnpc"])
+
+    # On Linux wchar_t should be 32-bits
+    # 16-bit library shouldn't be required due to compiler optimisations
+    if not env["builtin_pcre2"]:
+        env.ParseConfig("pkg-config libpcre2-32 --cflags --libs")
+
+    if not env["builtin_embree"]:
+        # No pkgconfig file so far, hardcode expected lib name.
+        env.Append(LIBS=["embree3"])
+
+    ## Flags
+
+    if os.system("pkg-config --exists alsa") == 0:  # 0 means found
+        print("Enabling ALSA")
+        env["alsa"] = True
+        env.Append(CPPDEFINES=["ALSA_ENABLED", "ALSAMIDI_ENABLED"])
+        env.ParseConfig("pkg-config alsa --cflags --libs"
+    else:
+        print("ALSA libraries not found, disabling driver")
+
+    if env["pulseaudio"]:
+        if os.system("pkg-config --exists libpulse") == 0:  # 0 means found
+            print("Enabling PulseAudio")
+            env.Append(CPPDEFINES=["PULSEAUDIO_ENABLED"])
+            env.ParseConfig("pkg-config --cflags libpulse")
+        else:
+            print("PulseAudio development libraries not found, disabling driver")
+
+    if platform.system() == "Linux":
+        env.Append(CPPDEFINES=["JOYDEV_ENABLED"])
+        if env["udev"]:
+            if os.system("pkg-config --exists libudev") == 0:  # 0 means found
+                print("Enabling udev support")
+                env.Append(CPPDEFINES=["UDEV_ENABLED"])
+                env.ParseConfig("pkg-config libudev --cflags --libs")
+            else:
+                print("libudev development libraries not found, disabling udev support")
+    else:
+        env["udev"] = False  # Linux specific
+
+    # Linkflags below this line should typically stay the last ones
+    if not env["builtin_zlib"]:
+        env.ParseConfig("pkg-config zlib --cflags --libs")
+
+    env.Prepend(CPPPATH=["#platform/linuxbsd"])
+
+    if env["x11"]:
+        if not env["vulkan"]:
+            print("Error: X11 support requires vulkan=yes")
+            env.Exit(255)
+        env.Append(CPPDEFINES=["X11_ENABLED"])
+
+    env.Append(CPPDEFINES=["UNIX_ENABLED"])
+    env.Append(CPPDEFINES=[("_FILE_OFFSET_BITS", 64)])
+
+    if env["vulkan"]:
+        env.Append(CPPDEFINES=["VULKAN_ENABLED"])
+        if not env["builtin_vulkan"]:
+            env.ParseConfig("pkg-config vulkan --cflags --libs")
+        if not env["builtin_glslang"]:
+            # No pkgconfig file for glslang so far
+            env.Append(LIBS=["glslang", "SPIRV"])
+
+        # env.Append(CPPDEFINES=['OPENGL_ENABLED'])
+        env.Append(LIBS=["GL"])
+
+    env.Append(LIBS=["pthread"])
+
+    if platform.system() == "Linux":
+        env.Append(LIBS=["dl"])
+
+    if platform.system().find("BSD") >= 0:
+        env["execinfo"] = True
+
+    if env["execinfo"]:
+        env.Append(LIBS=["execinfo"])
+
+    if not env["tools"]:
+        import subprocess
+        import re
+
+        linker_version_str = subprocess.check_output([env.subst(env["LINK"]), "-Wl,--version"]).decode("utf-8")
+        gnu_ld_version = re.search("^GNU ld [^$]*(\d+\.\d+)$", linker_version_str, re.MULTILINE)
+        if not gnu_ld_version:
+            print(
+                "Warning: Creating template binaries enabled for PCK embedding is currently only supported with GNU ld"
+            )
+        else:
+            if float(gnu_ld_version.group(1)) >= 2.30:
+                env.Append(LINKFLAGS=["-T", "platform/linuxbsd/pck_embed.ld"])
+            else:
+                env.Append(LINKFLAGS=["-T", "platform/linuxbsd/pck_embed.legacy.ld"])
+
+    ## Cross-compilation
+
+    if is64 and env["bits"] == "32":
+        env.Append(CCFLAGS=["-m32"])
+        env.Append(LINKFLAGS=["-m32", "-L/usr/lib/i386-linux-gnu"])
+    elif not is64 and env["bits"] == "64":
+        env.Append(CCFLAGS=["-m64"])
+        env.Append(LINKFLAGS=["-m64", "-L/usr/lib/i686-linux-gnu"])
+
+    # Link those statically for portability
+    if env["use_static_cpp"]:
+        env.Append(LINKFLAGS=["-static-libgcc", "-static-libstdc++"])
+        if env["use_llvm"]:
+            env["LINKCOM"] = env["LINKCOM"] + " -l:libatomic.a"
+
+    else:
+        if env["use_llvm"]:
+            env.Append(LIBS=["atomic"])
diff --git a/pkgs/development/tools/godot4/dont_clobber_environment.patch b/pkgs/development/tools/godot4/dont_clobber_environment.patch
new file mode 100644
index 000000000000..74e1241513ba
--- /dev/null
+++ b/pkgs/development/tools/godot4/dont_clobber_environment.patch
@@ -0,0 +1,19 @@
+diff --git a/SConstruct b/SConstruct
+index d138c7b250..c925bf908e 100644
+--- a/SConstruct
++++ b/SConstruct
+@@ -65,10 +65,10 @@ elif platform_arg == "javascript":
+ # want to have to pull in manually.
+ # Then we prepend PATH to make it take precedence, while preserving SCons' own entries.
+ env_base = Environment(tools=custom_tools)
+-env_base.PrependENVPath("PATH", os.getenv("PATH"))
+-env_base.PrependENVPath("PKG_CONFIG_PATH", os.getenv("PKG_CONFIG_PATH"))
+-if "TERM" in os.environ:  # Used for colored output.
+-    env_base["ENV"]["TERM"] = os.environ["TERM"]
++for k in ("TERM", "PATH", "PKG_CONFIG_PATH"):
++    if (k in os.environ):
++        env_base["ENV"][k] = os.environ[k]
++
+
+ env_base.disabled_modules = []
+ env_base.use_ptrcall = False
diff --git a/pkgs/development/tools/godot4/export-templates.nix b/pkgs/development/tools/godot4/export-templates.nix
new file mode 100644
index 000000000000..bfcf3e3b3dca
--- /dev/null
+++ b/pkgs/development/tools/godot4/export-templates.nix
@@ -0,0 +1,17 @@
+{ godot, lib }:
+
+# https://docs.godotengine.org/en/stable/development/compiling/compiling_for_x11.html#building-export-templates
+godot.overrideAttrs (oldAttrs: rec {
+  pname = "godot-export-templates";
+  sconsFlags = "target=release platform=x11 tools=no";
+  installPhase = ''
+    # The godot export command expects the export templates at
+    # .../share/godot/templates/3.2.3.stable with 3.2.3 being the godot version.
+    mkdir -p "$out/share/godot/templates/${oldAttrs.version}.stable"
+    cp bin/godot.x11.opt.64 $out/share/godot/templates/${oldAttrs.version}.stable/linux_x11_64_release
+  '';
+  outputs = [ "out" ];
+  meta.description =
+    "Free and Open Source 2D and 3D game engine (export templates)";
+  meta.maintainers = with lib.maintainers; [ twey jojosch ];
+})
diff --git a/pkgs/development/tools/godot4/headless.nix b/pkgs/development/tools/godot4/headless.nix
new file mode 100644
index 000000000000..a8d640eba1aa
--- /dev/null
+++ b/pkgs/development/tools/godot4/headless.nix
@@ -0,0 +1,18 @@
+{ godot, lib }:
+godot.overrideAttrs (oldAttrs: rec {
+  pname = "godot-headless";
+  sconsFlags = "target=release_debug platform=server tools=yes";
+  installPhase = ''
+    mkdir -p "$out/bin"
+    cp bin/godot_server.* $out/bin/godot-headless
+
+    mkdir "$dev"
+    cp -r modules/gdnative/include $dev
+
+    mkdir -p "$man/share/man/man6"
+    cp misc/dist/linux/godot.6 "$man/share/man/man6/"
+  '';
+  meta.description =
+    "Free and Open Source 2D and 3D game engine (headless build)";
+  meta.maintainers = with lib.maintainers; [ twey yusdacra ];
+})
diff --git a/pkgs/development/tools/godot4/pkg_config_additions.patch b/pkgs/development/tools/godot4/pkg_config_additions.patch
new file mode 100644
index 000000000000..087cd3634fb0
--- /dev/null
+++ b/pkgs/development/tools/godot4/pkg_config_additions.patch
@@ -0,0 +1,30 @@
+diff --git a/platform/linuxbsd/detect.py b/platform/linuxbsd/detect.py
+index 1487210..394cb9e 100755
+--- a/platform/linuxbsd/detect.py
++++ b/platform/linuxbsd/detect.py
+@@ -214,6 +214,9 @@ def configure(env):
+     env.ParseConfig("pkg-config xrandr --cflags --libs")
+     env.ParseConfig("pkg-config xrender --cflags --libs")
+     env.ParseConfig("pkg-config xi --cflags --libs")
++    env.ParseConfig("pkg-config xfixes --cflags --libs")
++    env.ParseConfig("pkg-config glu --cflags --libs")
++    env.ParseConfig("pkg-config zlib --cflags --libs")
+ 
+     if env["touch"]:
+         env.Append(CPPDEFINES=["TOUCH_ENABLED"])
+@@ -336,6 +339,7 @@ def configure(env):
+         print("Enabling ALSA")
+         env["alsa"] = True
+         env.Append(CPPDEFINES=["ALSA_ENABLED", "ALSAMIDI_ENABLED"])
++        env.ParseConfig("pkg-config alsa --cflags --libs")
+     else:
+         print("ALSA libraries not found, disabling driver")
+ 
+@@ -353,6 +357,7 @@ def configure(env):
+             if os.system("pkg-config --exists libudev") == 0:  # 0 means found
+                 print("Enabling udev support")
+                 env.Append(CPPDEFINES=["UDEV_ENABLED"])
++                env.ParseConfig("pkg-config libudev --cflags --libs")
+             else:
+                 print("libudev development libraries not found, disabling udev support")
+     else:
diff --git a/pkgs/development/tools/godot4/server.nix b/pkgs/development/tools/godot4/server.nix
new file mode 100644
index 000000000000..4254dc746b66
--- /dev/null
+++ b/pkgs/development/tools/godot4/server.nix
@@ -0,0 +1,18 @@
+{ godot, lib }:
+godot.overrideAttrs (oldAttrs: rec {
+  pname = "godot-server";
+  sconsFlags = "target=release platform=server tools=no";
+  installPhase = ''
+    mkdir -p "$out/bin"
+    cp bin/godot_server.* $out/bin/godot-server
+
+    mkdir "$dev"
+    cp -r modules/gdnative/include $dev
+
+    mkdir -p "$man/share/man/man6"
+    cp misc/dist/linux/godot.6 "$man/share/man/man6/"
+  '';
+  meta.description =
+    "Free and Open Source 2D and 3D game engine (server build)";
+  meta.maintainers = with lib.maintainers; [ twey yusdacra ];
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6b332b1a02cd..69af4083f27e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5350,6 +5350,8 @@ in
 
   godot = callPackage ../development/tools/godot {};
 
+  godot4 = callPackage ../development/tools/godot4 {};
+
   godot-export-templates = callPackage ../development/tools/godot/export-templates.nix { };
 
   godot-headless = callPackage ../development/tools/godot/headless.nix { };

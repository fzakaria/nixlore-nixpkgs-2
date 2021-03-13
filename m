From: "Michael Lingelbach" <m.j.lbach@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webkitgtk: fix build on darwin
Date: Sat, 13 Mar 2021 17:29:31 +0000
Message-ID: <116233.patch.374e34b062c3@nixpkgs.nixlore.dev>
In-Reply-To: <116233@nixpkgs.nixlore.dev>
References: <116233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116233/commits/374e34b062c36d19e6771089d0d58d8b1c932543
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/patch-WTF-wtf-Randomdevice.diff    |  87 ++++++++
 ...f-spi-darwin-ProcessMemoryFootprint-h.diff |  13 ++
 .../darwin/patch-Webcore-page-crypto.diff     |  22 ++
 .../darwin/patch-bundle-link-webcore.diff     |  11 +
 ...patch-enable-plugin-architecture-unix.diff |  16 ++
 .../webkitgtk/darwin/patch-ramsize.diff       |  67 ++++++
 ...owleopard-cmakelists-stdcformatmacros.diff |  12 ++
 ...-wtf-wtf-osallocatorposix-cpp-map-jit.diff |  16 ++
 ...putimeunix-cpp-darwin-version-restore.diff |  79 +++++++
 .../webkitgtk/darwin/patch-sources-gtk.diff   |  13 ++
 .../darwin/patch-web-process-main.diff        |  18 ++
 ...-audio-directconvolver-disable-veclib.diff |  11 +
 .../darwin/patch-webkit2gtk-272-macports.diff |  92 ++++++++
 .../darwin/patch-webkit2gtk-macports.diff     | 202 ++++++++++++++++++
 ...llocator-missingfcntl-h-older-systems.diff |  13 ++
 .../darwin/process-executable-path.diff       |  30 +++
 .../libraries/webkitgtk/default.nix           |  46 +++-
 17 files changed, 742 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/libraries/webkitgtk/darwin/patch-WTF-wtf-Randomdevice.diff
 create mode 100644 pkgs/development/libraries/webkitgtk/darwin/patch-WTF-wtf-spi-darwin-ProcessMemoryFootprint-h.diff
 create mode 100644 pkgs/development/libraries/webkitgtk/darwin/patch-Webcore-page-crypto.diff
 create mode 100644 pkgs/development/libraries/webkitgtk/darwin/patch-bundle-link-webcore.diff
 create mode 100644 pkgs/development/libraries/webkitgtk/darwin/patch-enable-plugin-architecture-unix.diff
 create mode 100644 pkgs/development/libraries/webkitgtk/darwin/patch-ramsize.diff
 create mode 100644 pkgs/development/libraries/webkitgtk/darwin/patch-snowleopard-cmakelists-stdcformatmacros.diff
 create mode 100644 pkgs/development/libraries/webkitgtk/darwin/patch-source-wtf-wtf-osallocatorposix-cpp-map-jit.diff
 create mode 100644 pkgs/development/libraries/webkitgtk/darwin/patch-source-wtf-wtf-unix-cputimeunix-cpp-darwin-version-restore.diff
 create mode 100644 pkgs/development/libraries/webkitgtk/darwin/patch-sources-gtk.diff
 create mode 100644 pkgs/development/libraries/webkitgtk/darwin/patch-web-process-main.diff
 create mode 100644 pkgs/development/libraries/webkitgtk/darwin/patch-webcore-platform-audio-directconvolver-disable-veclib.diff
 create mode 100644 pkgs/development/libraries/webkitgtk/darwin/patch-webkit2gtk-272-macports.diff
 create mode 100644 pkgs/development/libraries/webkitgtk/darwin/patch-webkit2gtk-macports.diff
 create mode 100644 pkgs/development/libraries/webkitgtk/darwin/patch-webkit2gtk-source-javascriptcore-jit-executableallocator-missingfcntl-h-older-systems.diff
 create mode 100644 pkgs/development/libraries/webkitgtk/darwin/process-executable-path.diff

diff --git a/pkgs/development/libraries/webkitgtk/darwin/patch-WTF-wtf-Randomdevice.diff b/pkgs/development/libraries/webkitgtk/darwin/patch-WTF-wtf-Randomdevice.diff
new file mode 100644
index 000000000000..bfd2ee910350
--- /dev/null
+++ b/pkgs/development/libraries/webkitgtk/darwin/patch-WTF-wtf-Randomdevice.diff
@@ -0,0 +1,87 @@
+diff --git Source/WTF/wtf/RandomDevice.cpp Source/WTF/wtf/RandomDevice.cpp
+index 89165f03..99251674 100644
+--- Source/WTF/wtf/RandomDevice.cpp
++++ Source/WTF/wtf/RandomDevice.cpp
+@@ -30,7 +30,7 @@
+ #include <stdint.h>
+ #include <stdlib.h>
+ 
+-#if !OS(DARWIN) && !OS(FUCHSIA) && OS(UNIX)
++#if (1)
+ #include <errno.h>
+ #include <fcntl.h>
+ #include <unistd.h>
+@@ -41,7 +41,7 @@
+ #include <wincrypt.h> // windows.h must be included before wincrypt.h.
+ #endif
+ 
+-#if OS(DARWIN)
++#if (0)
+ #include <CommonCrypto/CommonCryptoError.h>
+ #include <CommonCrypto/CommonRandom.h>
+ #endif
+@@ -52,7 +52,7 @@
+ 
+ namespace WTF {
+ 
+-#if !OS(DARWIN) && !OS(FUCHSIA) && OS(UNIX)
++#if (1)
+ NEVER_INLINE NO_RETURN_DUE_TO_CRASH static void crashUnableToOpenURandom()
+ {
+     CRASH();
+@@ -64,7 +64,7 @@ NEVER_INLINE NO_RETURN_DUE_TO_CRASH static void crashUnableToReadFromURandom()
+ }
+ #endif
+ 
+-#if !OS(DARWIN) && !OS(FUCHSIA) && !OS(WINDOWS)
++#if (1)
+ RandomDevice::RandomDevice()
+ {
+     int ret = 0;
+@@ -77,7 +77,7 @@ RandomDevice::RandomDevice()
+ }
+ #endif
+ 
+-#if !OS(DARWIN) && !OS(FUCHSIA) && !OS(WINDOWS)
++#if (1)
+ RandomDevice::~RandomDevice()
+ {
+     close(m_fd);
+@@ -88,11 +88,11 @@ RandomDevice::~RandomDevice()
+ // https://bugs.webkit.org/show_bug.cgi?id=170190
+ void RandomDevice::cryptographicallyRandomValues(unsigned char* buffer, size_t length)
+ {
+-#if OS(DARWIN)
++#if (0)
+     RELEASE_ASSERT(!CCRandomGenerateBytes(buffer, length));
+ #elif OS(FUCHSIA)
+     zx_cprng_draw(buffer, length);
+-#elif OS(UNIX)
++#elif (1)
+     ssize_t amountRead = 0;
+     while (static_cast<size_t>(amountRead) < length) {
+         ssize_t currentRead = read(m_fd, buffer + amountRead, length - amountRead);
+diff --git Source/WTF/wtf/RandomDevice.h Source/WTF/wtf/RandomDevice.h
+index 411bde3e..9c9c6da8 100644
+--- Source/WTF/wtf/RandomDevice.h
++++ Source/WTF/wtf/RandomDevice.h
+@@ -35,7 +35,7 @@ class RandomDevice {
+     WTF_MAKE_NONCOPYABLE(RandomDevice);
+     WTF_MAKE_FAST_ALLOCATED;
+ public:
+-#if OS(DARWIN) || OS(FUCHSIA) || OS(WINDOWS)
++#if (0)
+     RandomDevice() = default;
+ #else
+     RandomDevice();
+@@ -48,8 +48,8 @@ public:
+     void cryptographicallyRandomValues(unsigned char* buffer, size_t length);
+ 
+ private:
+-#if OS(DARWIN) || OS(FUCHSIA) || OS(WINDOWS)
+-#elif OS(UNIX)
++#if (0)
++#elif (1)
+     int m_fd { -1 };
+ #else
+ #error "This configuration doesn't have a strong source of randomness."
diff --git a/pkgs/development/libraries/webkitgtk/darwin/patch-WTF-wtf-spi-darwin-ProcessMemoryFootprint-h.diff b/pkgs/development/libraries/webkitgtk/darwin/patch-WTF-wtf-spi-darwin-ProcessMemoryFootprint-h.diff
new file mode 100644
index 000000000000..fef61cc50890
--- /dev/null
+++ b/pkgs/development/libraries/webkitgtk/darwin/patch-WTF-wtf-spi-darwin-ProcessMemoryFootprint-h.diff
@@ -0,0 +1,13 @@
+diff --git Source/WTF/wtf/spi/darwin/ProcessMemoryFootprint.h Source/WTF/wtf/spi/darwin/ProcessMemoryFootprint.h
+index 90852df6..525ace42 100644
+--- Source/WTF/wtf/spi/darwin/ProcessMemoryFootprint.h
++++ Source/WTF/wtf/spi/darwin/ProcessMemoryFootprint.h
+@@ -27,7 +27,7 @@
+ 
+ #if OS(DARWIN)
+ 
+-#if !PLATFORM(IOS_FAMILY_SIMULATOR) && __has_include(<libproc.h>)
++#if !PLATFORM(IOS_FAMILY_SIMULATOR) && __has_include(<libproc.h>) && (__MAC_OS_X_VERSION_MIN_REQUIRED >= 1090)
+ #    include <libproc.h>
+ #    if RUSAGE_INFO_CURRENT >= 4
+ #        define HAS_MAX_FOOTPRINT
diff --git a/pkgs/development/libraries/webkitgtk/darwin/patch-Webcore-page-crypto.diff b/pkgs/development/libraries/webkitgtk/darwin/patch-Webcore-page-crypto.diff
new file mode 100644
index 000000000000..e33df9df1aa7
--- /dev/null
+++ b/pkgs/development/libraries/webkitgtk/darwin/patch-Webcore-page-crypto.diff
@@ -0,0 +1,22 @@
+diff --git Source/WebCore/page/Crypto.cpp Source/WebCore/page/Crypto.cpp
+index 69c36e97..07969aad 100644
+--- Source/WebCore/page/Crypto.cpp
++++ Source/WebCore/page/Crypto.cpp
+@@ -36,7 +36,7 @@
+ #include <JavaScriptCore/ArrayBufferView.h>
+ #include <wtf/CryptographicallyRandomNumber.h>
+ 
+-#if OS(DARWIN)
++#if OS(DARWIN) && (__MAC_OS_X_VERSION_MIN_REQUIRED > 1090)
+ #include <CommonCrypto/CommonCryptor.h>
+ #include <CommonCrypto/CommonRandom.h>
+ #endif
+@@ -58,7 +58,7 @@ ExceptionOr<void> Crypto::getRandomValues(ArrayBufferView& array)
+         return Exception { TypeMismatchError };
+     if (array.byteLength() > 65536)
+         return Exception { QuotaExceededError };
+-#if OS(DARWIN)
++#if OS(DARWIN) && (__MAC_OS_X_VERSION_MIN_REQUIRED > 1090)
+     auto rc = CCRandomGenerateBytes(array.baseAddress(), array.byteLength());
+     RELEASE_ASSERT(rc == kCCSuccess);
+ #else
diff --git a/pkgs/development/libraries/webkitgtk/darwin/patch-bundle-link-webcore.diff b/pkgs/development/libraries/webkitgtk/darwin/patch-bundle-link-webcore.diff
new file mode 100644
index 000000000000..39c2fb3fc538
--- /dev/null
+++ b/pkgs/development/libraries/webkitgtk/darwin/patch-bundle-link-webcore.diff
@@ -0,0 +1,11 @@
+--- Source/WebKit/PlatformGTK.cmake.orig	2017-09-29 02:02:31.000000000 +0800
++++ Source/WebKit/PlatformGTK.cmake	2017-09-29 02:02:53.000000000 +0800
+@@ -1092,7 +1092,7 @@
+ 
+ add_library(webkit2gtkinjectedbundle MODULE "${WEBKIT_DIR}/WebProcess/InjectedBundle/API/glib/WebKitInjectedBundleMain.cpp")
+ ADD_WEBKIT_PREFIX_HEADER(webkit2gtkinjectedbundle)
+-target_link_libraries(webkit2gtkinjectedbundle WebKit)
++target_link_libraries(webkit2gtkinjectedbundle WebKit WebCore)
+ 
+ target_include_directories(webkit2gtkinjectedbundle PRIVATE
+     ${WebKit_INCLUDE_DIRECTORIES}
diff --git a/pkgs/development/libraries/webkitgtk/darwin/patch-enable-plugin-architecture-unix.diff b/pkgs/development/libraries/webkitgtk/darwin/patch-enable-plugin-architecture-unix.diff
new file mode 100644
index 000000000000..c4b01c04f8b7
--- /dev/null
+++ b/pkgs/development/libraries/webkitgtk/darwin/patch-enable-plugin-architecture-unix.diff
@@ -0,0 +1,16 @@
+--- Source/WebKit/config.h.orig	2018-06-13 23:57:05.000000000 +0800
++++ Source/WebKit/config.h	2018-06-13 23:59:35.000000000 +0800
+@@ -55,10 +55,10 @@
+ #endif
+ 
+ #ifndef PLUGIN_ARCHITECTURE_UNSUPPORTED
+-#if PLATFORM(MAC)
+-#define PLUGIN_ARCHITECTURE_MAC 1
+-#elif PLATFORM(GTK) && OS(UNIX) && !OS(MAC_OS_X)
++#if PLATFORM(GTK) && OS(UNIX)
+ #define PLUGIN_ARCHITECTURE_UNIX 1
++#elif PLATFORM(MAC)
++#define PLUGIN_ARCHITECTURE_MAC 1
+ #else
+ #define PLUGIN_ARCHITECTURE_UNSUPPORTED 1
+ #endif
diff --git a/pkgs/development/libraries/webkitgtk/darwin/patch-ramsize.diff b/pkgs/development/libraries/webkitgtk/darwin/patch-ramsize.diff
new file mode 100644
index 000000000000..f1bc41ba7bf1
--- /dev/null
+++ b/pkgs/development/libraries/webkitgtk/darwin/patch-ramsize.diff
@@ -0,0 +1,67 @@
+--- Source/WTF/wtf/RAMSize.cpp.orig	2019-10-14 22:59:02.000000000 -0700
++++ Source/WTF/wtf/RAMSize.cpp	2019-10-14 23:02:19.000000000 -0700
+@@ -29,6 +29,15 @@
+ #include <mutex>
+ #include <wtf/StdLibExtras.h>
+ 
++#if OS(DARWIN)
++#import <dispatch/dispatch.h>
++#import <mach/host_info.h>
++#import <mach/mach.h>
++#import <mach/mach_error.h>
++#import <math.h>
++static const size_t ramSizeGuess = 512 * MB;
++#else
++
+ #if OS(WINDOWS)
+ #include <windows.h>
+ #elif defined(USE_SYSTEM_MALLOC) && USE_SYSTEM_MALLOC
+@@ -39,6 +47,8 @@
+ #include <bmalloc/bmalloc.h>
+ #endif
+ 
++#endif //OS(DARWIN)
++
+ namespace WTF {
+ 
+ #if OS(WINDOWS)
+@@ -47,6 +57,29 @@
+ 
+ static size_t computeRAMSize()
+ {
++#if OS(DARWIN)
++    host_basic_info_data_t hostInfo;
++
++    mach_port_t host = mach_host_self();
++    mach_msg_type_number_t count = HOST_BASIC_INFO_COUNT;
++    kern_return_t r = host_info(host, HOST_BASIC_INFO, (host_info_t)&hostInfo, &count);
++    mach_port_deallocate(mach_task_self(), host);
++    if (r != KERN_SUCCESS) {
++        LOG_ERROR("%s : host_info(%d) : %s.\n", __FUNCTION__, r, mach_error_string(r));
++        return ramSizeGuess;
++    }
++
++    if (hostInfo.max_mem > std::numeric_limits<size_t>::max())
++        return std::numeric_limits<size_t>::max();
++
++    size_t sizeAccordingToKernel = static_cast<size_t>(hostInfo.max_mem);
++    size_t multiple = 128 * MB;
++
++    // Round up the memory size to a multiple of 128MB because max_mem may not be exactly 512MB
++    // (for example) and we have code that depends on those boundaries.
++    return ((sizeAccordingToKernel + multiple - 1) / multiple) * multiple;
++#else
++
+ #if OS(WINDOWS)
+     MEMORYSTATUSEX status;
+     status.dwLength = sizeof(status);
+@@ -65,6 +98,9 @@
+ #else
+     return bmalloc::api::availableMemory();
+ #endif
++
++#endif //OS(DARWIN)
++
+ }
+ 
+ size_t ramSize()
diff --git a/pkgs/development/libraries/webkitgtk/darwin/patch-snowleopard-cmakelists-stdcformatmacros.diff b/pkgs/development/libraries/webkitgtk/darwin/patch-snowleopard-cmakelists-stdcformatmacros.diff
new file mode 100644
index 000000000000..9b45bf38e888
--- /dev/null
+++ b/pkgs/development/libraries/webkitgtk/darwin/patch-snowleopard-cmakelists-stdcformatmacros.diff
@@ -0,0 +1,12 @@
+--- CMakeLists.txt.orig	2017-08-14 17:41:03.000000000 -0700
++++ CMakeLists.txt	2017-08-14 17:43:39.000000000 -0700
+@@ -18,6 +18,9 @@
+     set(ENABLE_TOOLS ON)
+ endif ()
+ 
++add_definitions(-D__STDC_FORMAT_MACROS)
++add_definitions(-DTARGET_OS_IOS=0)
++
+ # -----------------------------------------------------------------------------
+ # Determine which port will be built
+ # -----------------------------------------------------------------------------
diff --git a/pkgs/development/libraries/webkitgtk/darwin/patch-source-wtf-wtf-osallocatorposix-cpp-map-jit.diff b/pkgs/development/libraries/webkitgtk/darwin/patch-source-wtf-wtf-osallocatorposix-cpp-map-jit.diff
new file mode 100644
index 000000000000..8040dc72c236
--- /dev/null
+++ b/pkgs/development/libraries/webkitgtk/darwin/patch-source-wtf-wtf-osallocatorposix-cpp-map-jit.diff
@@ -0,0 +1,16 @@
+diff --git Source/WTF/wtf/posix/OSAllocatorPOSIX.cpp Source/WTF/wtf/posix/OSAllocatorPOSIX.cpp
+index a5eb8d44..051c439e 100644
+--- Source/WTF/wtf/posix/OSAllocatorPOSIX.cpp
++++ Source/WTF/wtf/posix/OSAllocatorPOSIX.cpp
+@@ -72,9 +72,11 @@ void* OSAllocator::reserveAndCommit(size_t bytes, Usage usage, bool writable, bo
+ 
+     int flags = MAP_PRIVATE | MAP_ANON;
+ #if OS(DARWIN)
++#if defined(MAP_JIT)
+     if (executable)
+         flags |= MAP_JIT;
+ #endif
++#endif
+ 
+ #if OS(DARWIN)
+     int fd = usage;
diff --git a/pkgs/development/libraries/webkitgtk/darwin/patch-source-wtf-wtf-unix-cputimeunix-cpp-darwin-version-restore.diff b/pkgs/development/libraries/webkitgtk/darwin/patch-source-wtf-wtf-unix-cputimeunix-cpp-darwin-version-restore.diff
new file mode 100644
index 000000000000..47be9329e9b9
--- /dev/null
+++ b/pkgs/development/libraries/webkitgtk/darwin/patch-source-wtf-wtf-unix-cputimeunix-cpp-darwin-version-restore.diff
@@ -0,0 +1,79 @@
+diff --git Source/WTF/wtf/unix/CPUTimeUnix.cpp Source/WTF/wtf/unix/CPUTimeUnix.cpp
+index 27990893..fe279865 100644
+--- Source/WTF/wtf/unix/CPUTimeUnix.cpp
++++ Source/WTF/wtf/unix/CPUTimeUnix.cpp
+@@ -26,6 +26,68 @@
+ #include "config.h"
+ #include "CPUTime.h"
+ 
++#if OS(DARWIN)
++#import <mach/mach.h>
++#import <mach/mach_time.h>
++#import <mach/task.h>
++#import <mach/task_info.h>
++#import <mach/thread_info.h>
++#import <sys/time.h>
++
++#include <wtf/Optional.h>
++
++namespace WTF {
++
++static const int64_t microsecondsPerSecond = 1000000;
++
++static int64_t timeValueToMicroseconds(const time_value_t& value)
++{
++    int64_t result = value.seconds;
++    result *= microsecondsPerSecond;
++    result += value.microseconds;
++    return result;
++}
++
++Optional<CPUTime> CPUTime::get()
++{
++    // Account for current threads.
++    task_thread_times_info threadInfoData;
++    mach_msg_type_number_t threadInfoCount = TASK_THREAD_TIMES_INFO_COUNT;
++    kern_return_t result = task_info(mach_task_self(), TASK_THREAD_TIMES_INFO, reinterpret_cast<task_info_t>(&threadInfoData), &threadInfoCount);
++    if (result != KERN_SUCCESS)
++        return nullopt;
++
++    int64_t userTime = timeValueToMicroseconds(threadInfoData.user_time);
++    int64_t systemTime = timeValueToMicroseconds(threadInfoData.system_time);
++
++    // Account for termined threads.
++    task_basic_info taskInfoData;
++    mach_msg_type_number_t taskInfoCount = TASK_BASIC_INFO_COUNT;
++    result = task_info(mach_task_self(), TASK_BASIC_INFO, reinterpret_cast<task_info_t>(&taskInfoData), &taskInfoCount);
++    if (result != KERN_SUCCESS)
++        return nullopt;
++
++    userTime += timeValueToMicroseconds(taskInfoData.user_time);
++    systemTime += timeValueToMicroseconds(taskInfoData.system_time);
++
++    return CPUTime { MonotonicTime::now(), Seconds::fromMicroseconds(userTime), Seconds::fromMicroseconds(systemTime) };
++}
++
++Seconds CPUTime::forCurrentThread()
++{
++    mach_msg_type_number_t infoCount = THREAD_BASIC_INFO_COUNT;
++    thread_basic_info_data_t info;
++
++    mach_port_t threadPort = mach_thread_self();
++    thread_info(threadPort, THREAD_BASIC_INFO, reinterpret_cast<thread_info_t>(&info), &infoCount);
++    mach_port_deallocate(mach_task_self(), threadPort);
++
++    return Seconds(info.user_time.seconds + info.system_time.seconds) + Seconds::fromMicroseconds(info.user_time.microseconds + info.system_time.microseconds);
++}
++
++}
++#else //OS(DARWIN)
++
+ #include <sys/resource.h>
+ #include <sys/time.h>
+ #include <time.h>
+@@ -54,3 +114,4 @@ Seconds CPUTime::forCurrentThread()
+ }
+ 
+ }
++#endif //OS(DARWIN)
+\ No newline at end of file
diff --git a/pkgs/development/libraries/webkitgtk/darwin/patch-sources-gtk.diff b/pkgs/development/libraries/webkitgtk/darwin/patch-sources-gtk.diff
new file mode 100644
index 000000000000..450ffe33e348
--- /dev/null
+++ b/pkgs/development/libraries/webkitgtk/darwin/patch-sources-gtk.diff
@@ -0,0 +1,13 @@
+--- Source/WebKit/PlatformGTK.cmake.orig	2019-11-08 10:28:00.000000000 +0100
++++ Source/WebKit/PlatformGTK.cmake	2020-07-21 15:22:28.000000000 +0200
+@@ -32,6 +32,10 @@
+     "SourcesGTK.txt"
+ )
+ 
++find_library(APPKIT_FRAMEWORK NAMES AppKit)
++target_link_libraries(WebKit PRIVATE ${APPKIT_FRAMEWORK})
++list(APPEND WebKit_SOURCES WebProcess/gtk/NSApplicationActivationPolicy.mm)
++
+ list(APPEND WebKit_MESSAGES_IN_FILES
+     UIProcess/ViewGestureController.messages.in
+ 
diff --git a/pkgs/development/libraries/webkitgtk/darwin/patch-web-process-main.diff b/pkgs/development/libraries/webkitgtk/darwin/patch-web-process-main.diff
new file mode 100644
index 000000000000..c004732578e5
--- /dev/null
+++ b/pkgs/development/libraries/webkitgtk/darwin/patch-web-process-main.diff
@@ -0,0 +1,18 @@
+--- Source/WebKit/WebProcess/gtk/WebProcessMainGtk.cpp.orig	2020-07-21 13:09:21.000000000 +0200
++++ Source/WebKit/WebProcess/gtk/WebProcessMainGtk.cpp	2020-07-21 15:27:56.000000000 +0200
+@@ -33,6 +33,7 @@
+ #include <gtk/gtk.h>
+ #include <libintl.h>
+ #include <libsoup/soup.h>
++#include "NSApplicationActivationPolicy.h"
+ 
+ #if PLATFORM(X11)
+ #include <X11/Xlib.h>
+@@ -57,6 +58,7 @@
+ 
+         bindtextdomain(GETTEXT_PACKAGE, LOCALEDIR);
+         bind_textdomain_codeset(GETTEXT_PACKAGE, "UTF-8");
++        SetActivationPolicyProhibited ();
+ 
+         return true;
+     }
diff --git a/pkgs/development/libraries/webkitgtk/darwin/patch-webcore-platform-audio-directconvolver-disable-veclib.diff b/pkgs/development/libraries/webkitgtk/darwin/patch-webcore-platform-audio-directconvolver-disable-veclib.diff
new file mode 100644
index 000000000000..76dd310f0e2e
--- /dev/null
+++ b/pkgs/development/libraries/webkitgtk/darwin/patch-webcore-platform-audio-directconvolver-disable-veclib.diff
@@ -0,0 +1,11 @@
+--- Source/WebCore/platform/audio/DirectConvolver.cpp.orig	2019-10-24 21:10:45.000000000 -0700
++++ Source/WebCore/platform/audio/DirectConvolver.cpp	2019-10-24 21:11:19.000000000 -0700
+@@ -32,7 +32,7 @@
+ 
+ #include "DirectConvolver.h"
+ 
+-#if OS(DARWIN)
++#if OS(DARWIN) && 0
+ #include <Accelerate/Accelerate.h>
+ #endif
+ 
diff --git a/pkgs/development/libraries/webkitgtk/darwin/patch-webkit2gtk-272-macports.diff b/pkgs/development/libraries/webkitgtk/darwin/patch-webkit2gtk-272-macports.diff
new file mode 100644
index 000000000000..1c392419bd28
--- /dev/null
+++ b/pkgs/development/libraries/webkitgtk/darwin/patch-webkit2gtk-272-macports.diff
@@ -0,0 +1,92 @@
+diff --git Source/WebKit/NetworkProcess/NetworkLoadParameters.h Source/WebKit/NetworkProcess/NetworkLoadParameters.h
+index de74d33a..fb021faa 100644
+--- Source/WebKit/NetworkProcess/NetworkLoadParameters.h
++++ Source/WebKit/NetworkProcess/NetworkLoadParameters.h
+@@ -35,6 +35,9 @@
+ #include <WebCore/SecurityOrigin.h>
+ #include <wtf/ProcessID.h>
+ 
++/* audit_token_t */
++#include <mach/message.h>
++
+ namespace WebKit {
+ 
+ enum class PreconnectOnly { No, Yes };
+diff --git Source/WebKit/Platform/IPC/ArgumentCoders.h Source/WebKit/Platform/IPC/ArgumentCoders.h
+index f1ea1ecb..12ceec79 100644
+--- Source/WebKit/Platform/IPC/ArgumentCoders.h
++++ Source/WebKit/Platform/IPC/ArgumentCoders.h
+@@ -34,6 +34,9 @@
+ #include <wtf/Unexpected.h>
+ #include <wtf/WallTime.h>
+ 
++/* audit_token_t */
++#include <mach/message.h>
++
+ namespace IPC {
+ 
+ // An argument coder works on POD types
+diff --git Source/WebKit/Shared/SandboxExtension.h Source/WebKit/Shared/SandboxExtension.h
+index 5839d3fc..6f110183 100644
+--- Source/WebKit/Shared/SandboxExtension.h
++++ Source/WebKit/Shared/SandboxExtension.h
+@@ -33,6 +33,9 @@
+ #include <wtf/Vector.h>
+ #include <wtf/text/WTFString.h>
+ 
++/* audit_token_t */
++#include <mach/message.h>
++
+ namespace IPC {
+ class Encoder;
+ class Decoder;
+diff --git Source/WebKit/UIProcess/API/glib/WebKitProtocolHandler.cpp Source/WebKit/UIProcess/API/glib/WebKitProtocolHandler.cpp
+index 57e8a557..45df4cf6 100644
+--- ./Source/WebKit/UIProcess/API/glib/WebKitProtocolHandler.cpp.orig	2019-11-22 04:57:54.000000000 -0800
++++ ./Source/WebKit/UIProcess/API/glib/WebKitProtocolHandler.cpp	2019-11-27 05:52:39.000000000 -0800
+@@ -273,7 +273,7 @@
+         "  <td><div class=\"titlename\">Type</div></td>"
+         "  <td>%s</td>"
+         " </tbody></tr>",
+-        PlatformDisplay::sharedDisplay().type() == PlatformDisplay::Type::Wayland ? "Wayland" : "X11");
++        "X11");
+ #endif
+ 
+     auto rect = IntRect(screenRect(nullptr));
+@@ -333,9 +333,10 @@
+         " </tbody></tr>",
+         webGLEnabled(request) ? "Yes" : "No");
+ 
++#if USE(GLX)
+     auto glContext = GLContext::createOffscreenContext();
+     glContext->makeContextCurrent();
+-
++#endif
+     g_string_append_printf(html,
+         " <tbody><tr>"
+         "  <td><div class=\"titlename\">API</div></td>"
+@@ -349,7 +350,7 @@
+         "  <td>%s</td>"
+         " </tbody></tr>",
+         nativeInterface());
+-
++#if USE(GLX)
+     g_string_append_printf(html,
+         " <tbody><tr>"
+         "  <td><div class=\"titlename\">GL_RENDERER</div></td>"
+@@ -377,7 +378,6 @@
+         "  <td>%s</td>"
+         " </tbody></tr>",
+         reinterpret_cast<const char*>(glGetString(GL_SHADING_LANGUAGE_VERSION)));
+-
+ #if USE(OPENGL_ES)
+     g_string_append_printf(html,
+         " <tbody><tr>"
+@@ -402,6 +402,7 @@
+         extensions->str);
+     g_string_free(extensions, TRUE);
+ #endif
++#endif
+ 
+     bool isGLX = false;
+ #if USE(GLX)
diff --git a/pkgs/development/libraries/webkitgtk/darwin/patch-webkit2gtk-macports.diff b/pkgs/development/libraries/webkitgtk/darwin/patch-webkit2gtk-macports.diff
new file mode 100644
index 000000000000..0ef694416fde
--- /dev/null
+++ b/pkgs/development/libraries/webkitgtk/darwin/patch-webkit2gtk-macports.diff
@@ -0,0 +1,202 @@
+commit 504d7c6714f59b27028a43949f0088f9c19b39d7
+Author: ken-cunningham-webuse <ken.cunningham.webuse@gmail.com>
+Date:   Sun Oct 13 16:03:12 2019 -0700
+
+    webkit2-gtk: patchset to enable build on MacPorts
+    
+    presently Mojave against 10.14 SDK, building X11
+
+diff --git Source/JavaScriptCore/shell/PlatformGTK.cmake Source/JavaScriptCore/shell/PlatformGTK.cmake
+index c4ac7c9a..cf2fc2d6 100644
+--- Source/JavaScriptCore/shell/PlatformGTK.cmake
++++ Source/JavaScriptCore/shell/PlatformGTK.cmake
+@@ -1,3 +1,7 @@
+ list(APPEND jsc_LIBRARIES
+     ${GLIB_LIBRARIES}
+ )
++
++list(APPEND jsc_PRIVATE_INCLUDE_DIRECTORIES
++	${WTF_DIR}
++)
+diff --git Source/WTF/CMakeLists.txt Source/WTF/CMakeLists.txt
+index 7c615c55..dd221b1a 100644
+--- Source/WTF/CMakeLists.txt
++++ Source/WTF/CMakeLists.txt
+@@ -6,6 +6,6 @@ add_subdirectory(wtf)
+ 
+ # Apple builds have the ICU headers checked into ${WTF_DIR}/icu
+ # Copy them into ${ICU_INCLUDE_DIRS} so the build behaves like find_package was used
+-if (APPLE)
++if (DISABLEAPPLE)
+     file(COPY ${WTF_DIR}/icu/unicode DESTINATION ${ICU_INCLUDE_DIRS})
+ endif ()
+diff --git Source/WebCore/CMakeLists.txt Source/WebCore/CMakeLists.txt
+index a5b62f40..440ef671 100644
+--- Source/WebCore/CMakeLists.txt
++++ Source/WebCore/CMakeLists.txt
+@@ -173,6 +173,10 @@ set(WebCore_SYSTEM_INCLUDE_DIRECTORIES
+     ${ZLIB_INCLUDE_DIRS}
+ )
+ 
++list(APPEND WebCore_SYSTEM_INCLUDE_DIRECTORIES
++	${PAL_DIR}
++)
++
+ set(WebCore_IDL_INCLUDES
+     css
+     dom
+diff --git Source/WebCore/PAL/pal/spi/cocoa/CommonCryptoSPI.h Source/WebCore/PAL/pal/spi/cocoa/CommonCryptoSPI.h
+new file mode 100644
+index 00000000..cf113819
+--- /dev/null
++++ Source/WebCore/PAL/pal/spi/cocoa/CommonCryptoSPI.h
+@@ -0,0 +1,117 @@
++/*
++ * Copyright (C) 2013-2019 Apple Inc. All rights reserved.
++ *
++ * Redistribution and use in source and binary forms, with or without
++ * modification, are permitted provided that the following conditions
++ * are met:
++ * 1. Redistributions of source code must retain the above copyright
++ *    notice, this list of conditions and the following disclaimer.
++ * 2. Redistributions in binary form must reproduce the above copyright
++ *    notice, this list of conditions and the following disclaimer in the
++ *    documentation and/or other materials provided with the distribution.
++ *
++ * THIS SOFTWARE IS PROVIDED BY APPLE INC. AND ITS CONTRIBUTORS ``AS IS''
++ * AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO,
++ * THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR
++ * PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL APPLE INC. OR ITS CONTRIBUTORS
++ * BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
++ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
++ * SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
++ * INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
++ * CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
++ * ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF
++ * THE POSSIBILITY OF SUCH DAMAGE.
++ */
++
++#pragma once
++
++#if USE(APPLE_INTERNAL_SDK)
++
++#include <CommonCrypto/CommonCryptorSPI.h>
++#include <CommonCrypto/CommonDigestSPI.h>
++#include <CommonCrypto/CommonECCryptor.h>
++#include <CommonCrypto/CommonKeyDerivationSPI.h>
++#include <CommonCrypto/CommonRSACryptor.h>
++#include <CommonCrypto/CommonRSACryptorSPI.h>
++
++#else
++
++#ifndef _CC_RSACRYPTOR_H_
++enum {
++    kCCDigestNone = 0,
++    kCCDigestSHA1 = 8,
++    kCCDigestSHA224 = 9,
++    kCCDigestSHA256 = 10,
++    kCCDigestSHA384 = 11,
++    kCCDigestSHA512 = 12,
++};
++typedef uint32_t CCDigestAlgorithm;
++
++enum {
++    ccRSAKeyPublic = 0,
++    ccRSAKeyPrivate = 1
++};
++typedef uint32_t CCRSAKeyType;
++
++enum {
++    ccPKCS1Padding = 1001,
++    ccOAEPPadding = 1002,
++    ccRSAPSSPadding = 1005
++};
++typedef uint32_t CCAsymmetricPadding;
++#endif
++
++typedef struct _CCRSACryptor *CCRSACryptorRef;
++extern "C" CCCryptorStatus CCRSACryptorEncrypt(CCRSACryptorRef publicKey, CCAsymmetricPadding padding, const void *plainText, size_t plainTextLen, void *cipherText, size_t *cipherTextLen, const void *tagData, size_t tagDataLen, CCDigestAlgorithm digestType);
++extern "C" CCCryptorStatus CCRSACryptorDecrypt(CCRSACryptorRef privateKey, CCAsymmetricPadding padding, const void *cipherText, size_t cipherTextLen, void *plainText, size_t *plainTextLen, const void *tagData, size_t tagDataLen, CCDigestAlgorithm digestType);
++extern "C" CCCryptorStatus CCRSACryptorSign(CCRSACryptorRef privateKey, CCAsymmetricPadding padding, const void *hashToSign, size_t hashSignLen, CCDigestAlgorithm digestType, size_t saltLen, void *signedData, size_t *signedDataLen);
++extern "C" CCCryptorStatus CCRSACryptorVerify(CCRSACryptorRef publicKey, CCAsymmetricPadding padding, const void *hash, size_t hashLen, CCDigestAlgorithm digestType, size_t saltLen, const void *signedData, size_t signedDataLen);
++extern "C" CCCryptorStatus CCRSACryptorGeneratePair(size_t keysize, uint32_t e, CCRSACryptorRef *publicKey, CCRSACryptorRef *privateKey);
++extern "C" CCRSACryptorRef CCRSACryptorGetPublicKeyFromPrivateKey(CCRSACryptorRef privkey);
++extern "C" void CCRSACryptorRelease(CCRSACryptorRef key);
++extern "C" CCCryptorStatus CCRSAGetKeyComponents(CCRSACryptorRef rsaKey, uint8_t *modulus, size_t *modulusLength, uint8_t *exponent, size_t *exponentLength, uint8_t *p, size_t *pLength, uint8_t *q, size_t *qLength);
++extern "C" CCRSAKeyType CCRSAGetKeyType(CCRSACryptorRef key);
++extern "C" CCCryptorStatus CCRSACryptorImport(const void *keyPackage, size_t keyPackageLen, CCRSACryptorRef *key);
++extern "C" CCCryptorStatus CCRSACryptorExport(CCRSACryptorRef key, void *out, size_t *outLen);
++
++extern "C" CCCryptorStatus CCRSAGetCRTComponentsSizes(CCRSACryptorRef rsaKey, size_t *dpSize, size_t *dqSize, size_t *qinvSize);
++extern "C" CCCryptorStatus CCRSAGetCRTComponents(CCRSACryptorRef rsaKey, void *dp, size_t dpSize, void *dq, size_t dqSize, void *qinv, size_t qinvSize);
++
++#ifndef _CC_ECCRYPTOR_H_
++enum {
++    ccECKeyPublic = 0,
++    ccECKeyPrivate = 1,
++};
++typedef uint32_t CCECKeyType;
++
++enum {
++    kCCImportKeyBinary = 0,
++};
++typedef uint32_t CCECKeyExternalFormat;
++#endif
++
++typedef struct _CCECCryptor *CCECCryptorRef;
++extern "C" CCCryptorStatus CCECCryptorGeneratePair(size_t keysize, CCECCryptorRef *publicKey, CCECCryptorRef *privateKey);
++extern "C" void CCECCryptorRelease(CCECCryptorRef key);
++extern "C" CCCryptorStatus CCECCryptorImportKey(CCECKeyExternalFormat format, const void *keyPackage, size_t keyPackageLen, CCECKeyType keyType, CCECCryptorRef *key);
++extern "C" CCCryptorStatus CCECCryptorExportKey(CCECKeyExternalFormat format, void *keyPackage, size_t *keyPackageLen, CCECKeyType keyType, CCECCryptorRef key);
++extern "C" int CCECGetKeySize(CCECCryptorRef key);
++extern "C" CCCryptorStatus CCECCryptorCreateFromData(size_t keySize, uint8_t *qX, size_t qXLength, uint8_t *qY, size_t qYLength, CCECCryptorRef *ref);
++extern "C" CCCryptorStatus CCECCryptorGetKeyComponents(CCECCryptorRef ecKey, size_t *keySize, uint8_t *qX, size_t *qXLength, uint8_t *qY, size_t *qYLength, uint8_t *d, size_t *dLength);
++extern "C" CCCryptorStatus CCECCryptorComputeSharedSecret(CCECCryptorRef privateKey, CCECCryptorRef publicKey, void *out, size_t *outLen);
++extern "C" CCCryptorStatus CCECCryptorSignHash(CCECCryptorRef privateKey, const void *hashToSign, size_t hashSignLen, void *signedData, size_t *signedDataLen);
++extern "C" CCCryptorStatus CCECCryptorVerifyHash(CCECCryptorRef publicKey, const void *hash, size_t hashLen, const void *signedData, size_t signedDataLen, uint32_t *valid);
++
++#ifndef CommonCrypto_CommonNistKeyDerivation_h
++enum {
++    kCCKDFAlgorithmHKDF = 6
++};
++typedef uint32_t CCKDFAlgorithm;
++#endif
++
++extern "C" CCStatus CCKeyDerivationHMac(CCKDFAlgorithm algorithm, CCDigestAlgorithm digest, unsigned rounds, const void *keyDerivationKey, size_t keyDerivationKeyLen, const void *label, size_t labelLen, const void *context, size_t contextLen, const void *iv, size_t ivLen, const void *salt, size_t saltLen, void *derivedKey, size_t derivedKeyLen);
++
++extern "C" CCCryptorStatus CCCryptorGCM(CCOperation op, CCAlgorithm alg, const void* key, size_t keyLength, const void* iv, size_t ivLen, const void* aData, size_t aDataLen, const void* dataIn, size_t dataInLength, void* dataOut, void* tag, size_t* tagLength);
++extern "C" CCCryptorStatus CCRSACryptorCreateFromData(CCRSAKeyType keyType, const uint8_t *modulus, size_t modulusLength, const uint8_t *exponent, size_t exponentLength, const uint8_t *p, size_t pLength, const uint8_t *q, size_t qLength, CCRSACryptorRef *ref);
++
++#endif // !USE(APPLE_INTERNAL_SDK)
+--- Source/WebCore/platform/graphics/gstreamer/MediaPlayerPrivateGStreamer.cpp.orig	2019-11-26 03:02:20.000000000 -0800
++++ Source/WebCore/platform/graphics/gstreamer/MediaPlayerPrivateGStreamer.cpp	2019-11-26 14:56:04.000000000 -0800
+@@ -153,9 +153,9 @@
+ 
+ // gstglapi.h may include eglplatform.h and it includes X.h, which
+ // defines None, breaking MediaPlayer::None enum
+-#if PLATFORM(X11) && GST_GL_HAVE_PLATFORM_EGL
++#if PLATFORM(X11)
+ #undef None
+-#endif // PLATFORM(X11) && GST_GL_HAVE_PLATFORM_EGL
++#endif // PLATFORM(X11)
+ #include "VideoTextureCopierGStreamer.h"
+ #endif // USE(GSTREAMER_GL)
+ 
+@@ -795,7 +795,7 @@
+     if (GST_STATE(m_pipeline.get()) < GST_STATE_PAUSED)
+         return MediaTime::invalidTime();
+ 
+-    int64_t duration = 0;
++    gint64 duration = 0;
+     if (!gst_element_query_duration(m_pipeline.get(), GST_FORMAT_TIME, &duration) || !GST_CLOCK_TIME_IS_VALID(duration)) {
+         GST_DEBUG_OBJECT(pipeline(), "Time duration query failed for %s", m_url.string().utf8().data());
+         return MediaTime::positiveInfiniteTime();
+@@ -2332,7 +2332,7 @@
+             GUniqueOutPtr<GstStructure> responseHeaders;
+             if (gst_structure_get(structure, "response-headers", GST_TYPE_STRUCTURE, &responseHeaders.outPtr(), nullptr)) {
+                 CString contentLengthHeaderName = httpHeaderNameString(HTTPHeaderName::ContentLength).utf8();
+-                uint64_t contentLength = 0;
++                guint64 contentLength = 0;
+                 if (!gst_structure_get_uint64(responseHeaders.get(), contentLengthHeaderName.data(), &contentLength)) {
+                     // souphttpsrc sets a string for Content-Length, so
+                     // handle it here, until we remove the webkit+ protocol
diff --git a/pkgs/development/libraries/webkitgtk/darwin/patch-webkit2gtk-source-javascriptcore-jit-executableallocator-missingfcntl-h-older-systems.diff b/pkgs/development/libraries/webkitgtk/darwin/patch-webkit2gtk-source-javascriptcore-jit-executableallocator-missingfcntl-h-older-systems.diff
new file mode 100644
index 000000000000..1467441a2bc3
--- /dev/null
+++ b/pkgs/development/libraries/webkitgtk/darwin/patch-webkit2gtk-source-javascriptcore-jit-executableallocator-missingfcntl-h-older-systems.diff
@@ -0,0 +1,13 @@
+--- Source/JavaScriptCore/jit/ExecutableAllocator.cpp.orig	2019-11-30 14:05:23.000000000 -0800
++++ Source/JavaScriptCore/jit/ExecutableAllocator.cpp	2019-11-30 14:07:28.000000000 -0800
+@@ -43,6 +43,10 @@
+ #include <sys/mman.h>
+ #endif
+ 
++#if OS(DARWIN) && (__MAC_OS_X_VERSION_MAX_ALLOWED <= 1070)
++#include <sys/fcntl.h>
++#endif
++
+ #if PLATFORM(IOS_FAMILY)
+ #include <wtf/cocoa/Entitlements.h>
+ #endif
diff --git a/pkgs/development/libraries/webkitgtk/darwin/process-executable-path.diff b/pkgs/development/libraries/webkitgtk/darwin/process-executable-path.diff
new file mode 100644
index 000000000000..972b33910ecb
--- /dev/null
+++ b/pkgs/development/libraries/webkitgtk/darwin/process-executable-path.diff
@@ -0,0 +1,30 @@
+--- Source/WebKit/Shared/glib/ProcessExecutablePathGLib.cpp.orig	2019-02-18 10:10:26.000000000 +0100
++++ Source/WebKit/Shared/glib/ProcessExecutablePathGLib.cpp	2020-05-22 14:17:01.000000000 +0200
+@@ -33,7 +33,6 @@
+ 
+ namespace WebKit {
+ 
+-#if ENABLE(DEVELOPER_MODE)
+ static String getExecutablePath()
+ {
+     CString executablePath = getCurrentExecutablePath();
+@@ -41,11 +40,9 @@
+         return FileSystem::directoryName(FileSystem::stringFromFileSystemRepresentation(executablePath.data()));
+     return { };
+ }
+-#endif
+ 
+ static String findWebKitProcess(const char* processName)
+ {
+-#if ENABLE(DEVELOPER_MODE)
+     static const char* execDirectory = g_getenv("WEBKIT_EXEC_PATH");
+     if (execDirectory) {
+         String processPath = FileSystem::pathByAppendingComponent(FileSystem::stringFromFileSystemRepresentation(execDirectory), processName);
+@@ -59,7 +56,6 @@
+         if (FileSystem::fileExists(processPath))
+             return processPath;
+     }
+-#endif
+ 
+     return FileSystem::pathByAppendingComponent(FileSystem::stringFromFileSystemRepresentation(PKGLIBEXECDIR), processName);
+ }
diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index 490adf8e325c..cd61e2afd3aa 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -1,6 +1,7 @@
 { lib, stdenv
 , fetchurl
 , perl
+, fetchpatch
 , python3
 , ruby
 , bison
@@ -63,20 +64,45 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" ];
 
-  separateDebugInfo = stdenv.isLinux;
+  separateDebugInfo = stdenv.hostPlatform.isLinux;
 
   src = fetchurl {
     url = "https://webkitgtk.org/releases/${pname}-${version}.tar.xz";
     sha256 = "07vzbbnvz69rn9pciji4axfpclp98bpj4a0br2z0gbn5wc4an3bx";
   };
 
-  patches = optionals stdenv.isLinux [
+  patches = optionals stdenv.hostPlatform.isLinux [
     (substituteAll {
       src = ./fix-bubblewrap-paths.patch;
       inherit (builtins) storeDir;
     })
     ./libglvnd-headers.patch
-  ];
+    ./darwin/patch-WTF-wtf-Randomdevice.diff
+    ./darwin/patch-WTF-wtf-spi-darwin-ProcessMemoryFootprint-h.diff
+    ./darwin/patch-Webcore-page-crypto.diff
+    ./darwin/patch-bundle-link-webcore.diff
+    ./darwin/patch-enable-plugin-architecture-unix.diff
+    ./darwin/patch-ramsize.diff
+    ./darwin/patch-snowleopard-cmakelists-stdcformatmacros.diff
+    ./darwin/patch-source-wtf-wtf-osallocatorposix-cpp-map-jit.diff
+    ./darwin/patch-source-wtf-wtf-unix-cputimeunix-cpp-darwin-version-restore.diff
+    ./darwin/patch-sources-gtk.diff
+    ./darwin/patch-web-process-main.diff
+    ./darwin/patch-webcore-platform-audio-directconvolver-disable-veclib.diff
+    ./darwin/patch-webkit2gtk-272-macports.diff
+    ./darwin/patch-webkit2gtk-macports.diff
+    ./darwin/patch-webkit2gtk-source-javascriptcore-jit-executableallocator-missingfcntl-h-older-systems.diff
+    ./darwin/process-executable-path.diff
+  # ];
+  ] ++ optional stdenv.hostPlatform.isDarwin [
+     (fetchpatch {
+       name = "use_apple_icu_as_fallback.patch";
+       url = "https://bug-220081-attachments.webkit.org/attachment.cgi?id=416707&action=diff&format=raw";
+       excludes = [ "ChangeLog" "Source/WTF/ChangeLog" ];
+       sha256 = "000was24gskf3m1i23rx6k98vn77n4d49qr54rdf2nb1b1fjmf42";
+     })
+   ]
+  ;
 
   preConfigure = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
     # Ignore gettext in cmake_prefix_path so that find_program doesn't
@@ -134,10 +160,12 @@ stdenv.mkDerivation rec {
     libXdmcp
     libXt
     libXtst
-  ]) ++ optionals stdenv.isDarwin [
+  ]) ++ optionals stdenv.hostPlatform.isDarwin [
     libedit
     readline
   ] ++ optionals stdenv.isLinux [
+    libwpe
+    libwpe-fdo
     bubblewrap
     libseccomp
     systemd
@@ -156,6 +184,7 @@ stdenv.mkDerivation rec {
     "-DUSE_LIBHYPHEN=OFF"
     "-DUSE_WPE_RENDERER=OFF"
   ] ++ optionals stdenv.isDarwin [
+    "-DENABLE_GRAPHICS_CONTEXT_GL=OFF"
     "-DENABLE_GRAPHICS_CONTEXT_3D=OFF"
     "-DENABLE_GTKDOC=OFF"
     "-DENABLE_MINIBROWSER=OFF"
@@ -167,11 +196,16 @@ stdenv.mkDerivation rec {
     "-DENABLE_X11_TARGET=OFF"
     "-DUSE_ACCELERATE=0"
     "-DUSE_SYSTEM_MALLOC=ON"
-  ] ++ optional (stdenv.isLinux && enableGLES) "-DENABLE_GLES2=ON";
+    "-DUSE_SYSTEMD=OFF"
+    "-DUSE_APPLE_ICU=OFF"
+    "-DENABLE_WEB_CRYPTO=OFF"
+  ] ++ optional (stdenv.hostPlatform.isLinux && enableGLES) "-DENABLE_GLES2=ON";
 
   postPatch = ''
     patchShebangs .
-  '';
+  '' + '' 
+     sed -i '1i#include<malloc/malloc.h>' Source/WTF/wtf/FastMalloc.cpp
+   '';
 
   meta = {
     description = "Web content rendering engine, GTK port";

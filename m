From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] firefox: warn users that drmSupport=false argument does nothing
Date: Sat, 07 May 2022 08:44:40 +0000
Message-ID: <171929.patch.5ac9d95fa7a0@nixpkgs.nixlore.dev>
In-Reply-To: <171929@nixpkgs.nixlore.dev>
References: <171929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171929/commits/5ac9d95fa7a012a0b42594860061f929c7959bea
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs drmSupport?true option to the firefox package causes
compilation with --disable-eme.  This flag has been silently ignored
by Firefox since September of 2016.  I only noticed because some
recent change caused --disable-eme on aarch64 to cause a build failure
(shown below).

We should not mislead users into thinking that it is possible to turn
off EME at compile time.

This commit asserts `drmSupport` and prints an explanation of the
situation if that assertion fails.  I recommend we leave this
assertion for one release cycle to warn anybody who might have been
using it, and then drop the option in the following release.

 0:11.70(B Traceback (most recent call last):(B
 0:11.70(B   File "/build/firefox-91.8.0/configure.py", line 226, in <module>(B
 0:11.71(B     sys.exit(main(sys.argv))(B
 0:11.71(B   File "/build/firefox-91.8.0/configure.py", line 50, in main(B
 0:11.71(B     sandbox.run(os.path.join(os.path.dirname(__file__), "moz.configure"))(B
 0:11.71(B   File "/build/firefox-91.8.0/python/mozbuild/mozbuild/configure/__init__.py", line 507, in run(B
 0:11.71(B     self._value_for(option)(B
 0:11.71(B   File "/build/firefox-91.8.0/python/mozbuild/mozbuild/configure/__init__.py", line 612, in _value_for(B
 0:11.71(B     return self._value_for_option(obj)(B
 0:11.71(B   File "/build/firefox-91.8.0/python/mozbuild/mozbuild/util.py", line 1050, in method_call(B
 0:11.72(B     cache[args] = self.func(instance, *args)(B
 0:11.72(B   File "/build/firefox-91.8.0/python/mozbuild/mozbuild/configure/__init__.py", line 679, in _value_for_option(B
 0:11.72(B     raise InvalidOptionError((B
 0:11.72(B mozbuild.configure.options.InvalidOptionError: --disable-eme is not available in this configuration(B
Error running mach:

    ['configure', '--prefix=/nix/store/4s2hn4hnm96frmdh6bd6qzxsphvsdf1y-firefox-esr-unwrapped-91.8.0esr', '--disable-tests', '--disable-updater', '--enable-application=browser', '--enable-default-toolkit=cairo-gtk3-wayland', '--enable-system-pixman', '--with-libclang-path=/nix/store/cggszyf7mjlzrp9vxrlffvdr9nqjjd13-clang-14.0.1-lib/lib', '--with-system-ffi', '--with-system-icu', '--disable-dbus', '--disable-accessibility', '--with-system-jpeg', '--with-system-libevent', '--with-system-libvpx', '--with-system-nspr', '--with-system-nss', '--with-system-png', '--with-system-webp', '--with-system-zlib', '--enable-lto=cross', '--enable-linker=lld', '--enable-alsa', '--disable-pulseaudio', '--enable-ffmpeg', '--enable-jemalloc', '--disable-necko-wifi', '--enable-negotiateauth', '--disable-webrtc', '--disable-crashreporter', '--disable-eme', '--disable-debug', '--enable-optimize', '--enable-release', '--enable-debug-symbols', '--disable-strip', '--disable-install-strip', '--enable-official-branding']

The error occurred in code that was called by the mach command. This is either
a bug in the called code itself or in the way that mach is calling it.
You can invoke |./mach busted| to check if this issue is already on file. If it
isn't, please use |./mach busted file configure| to report it. If |./mach busted| is
misbehaving, you can also inspect the dependencies of bug 1543241.

If filing a bug, please include the full output of mach, including this error
message.

The details of the failure are as follows:

Exception: Process executed with non-0 exit code 1: ['/nix/store/s6lwpx258l9ypq8phghzdhrnidnfgjk3-python3-3.9.12/bin/python3', '/build/firefox-91.8.0/configure.py', '--prefix=/nix/store/4s2hn4hnm96frmdh6bd6qzxsphvsdf1y-firefox-esr-unwrapped-91.8.0esr', '--disable-tests', '--disable-updater', '--enable-application=browser', '--enable-default-toolkit=cairo-gtk3-wayland', '--enable-system-pixman', '--with-libclang-path=/nix/store/cggszyf7mjlzrp9vxrlffvdr9nqjjd13-clang-14.0.1-lib/lib', '--with-system-ffi', '--with-system-icu', '--disable-dbus', '--disable-accessibility', '--with-system-jpeg', '--with-system-libevent', '--with-system-libvpx', '--with-system-nspr', '--with-system-nss', '--with-system-png', '--with-system-webp', '--with-system-zlib', '--enable-lto=cross', '--enable-linker=lld', '--enable-alsa', '--disable-pulseaudio', '--enable-ffmpeg', '--enable-jemalloc', '--disable-necko-wifi', '--enable-negotiateauth', '--disable-webrtc', '--disable-crashreporter', '--disable-eme', '--disable-debug', '--enable-optimize', '--enable-release', '--enable-debug-symbols', '--disable-strip', '--disable-install-strip', '--enable-official-branding']

  File "/build/firefox-91.8.0/python/mozbuild/mozbuild/build_commands.py", line 185, in configure
    return driver.configure(
  File "/build/firefox-91.8.0/python/mozbuild/mozbuild/controller/building.py", line 1528, in configure
    status = self._run_command_in_objdir(
  File "/build/firefox-91.8.0/python/mozbuild/mozbuild/base.py", line 845, in _run_command_in_objdir
    return self.run_process(cwd=self.topobjdir, **args)
  File "/build/firefox-91.8.0/python/mach/mach/mixin/process.py", line 176, in run_process
    raise Exception(
note: keeping build directory '/tmp/nix-build-firefox-esr-unwrapped-91.8.0esr.drv-1'
---
 .../from_md/release-notes/rl-2205.section.xml | 11 +++++++++
 .../manual/release-notes/rl-2205.section.md   |  2 ++
 .../networking/browsers/firefox/common.nix    | 23 +++++++++++++------
 3 files changed, 29 insertions(+), 7 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index ab0edcebc679..c6cd77b2b802 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -1237,6 +1237,17 @@
           unmaintained
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <literal>firefox</literal> no longer allows the
+          <literal>drmSupport</literal> argument to be set to
+          <literal>false</literal>; this had previously passed the
+          <literal>--disable-eme</literal> configuration flag, which
+          Firefox
+          <link xlink:href="https://hg.mozilla.org/releases/mozilla-aurora/rev/afc827378c1075c2d849f07f64a4021235a51586">began
+          silently ignoring</link> in September of 2016.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <literal>pkgs._7zz</literal> is now correctly licensed as
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index af65ae461312..bb5a08c9852d 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -511,6 +511,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - `pkgs.docbookrx` was removed since it's unmaintained
 
+- `firefox` no longer allows the `drmSupport` argument to be set to `false`; this had previously passed the `--disable-eme` configuration flag, which Firefox [began silently ignoring](https://hg.mozilla.org/releases/mozilla-aurora/rev/afc827378c1075c2d849f07f64a4021235a51586) in September of 2016.
+
 - `pkgs._7zz` is now correctly licensed as LGPL3+ and BSD3 with optional unfree unRAR licensed code
 
 - The `vim.customize` function produced by `vimUtils.makeCustomizable` now has a slightly different interface:
diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index e1506239f457..da6679814cac 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -100,12 +100,7 @@
 
 # digital rights managemewnt
 
-# This flag controls whether Firefox will show the nagbar, that allows
-# users at runtime the choice to enable Widevine CDM support when a site
-# requests it.
-# Controlling the nagbar and widevine CDM at runtime is possible by setting
-# `browser.eme.ui.enabled` and `media.gmp-widevinecdm.enabled` accordingly
-, drmSupport ? true
+, drmSupport ? true   # see assert below
 
 ## other
 
@@ -135,6 +130,21 @@
 assert stdenv.cc.libc or null != null;
 assert pipewireSupport -> !waylandSupport || !webrtcSupport -> throw "${pname}: pipewireSupport requires both wayland and webrtc support.";
 
+assert !drmSupport -> throw ''
+It appears that you have selected the drmSupport=false option, which
+used to pass the --disable-eme flag to Firefox.  Firefox removed the
+ability to disable DRM (EME) support at compile time in this commit:
+
+  https://hg.mozilla.org/releases/mozilla-aurora/rev/afc827378c1075c2d849f07f64a4021235a51586
+
+Ever since that commit, Firefox's configuration machinery has silently
+ignored this compile-time flag on x86_64, and produces a compile
+failure on aarch64.  In order to reliably block DRM you must now use
+"Enterprise Policies":
+
+  https://github.com/mozilla/policy-templates/blob/master/README.md#encryptedmediaextensions
+'';
+
 let
   flag = tf: x: [(if tf then "--enable-${x}" else "--disable-${x}")];
 
@@ -310,7 +320,6 @@ buildStdenv.mkDerivation ({
   ++ flag gssSupport "negotiateauth"
   ++ flag webrtcSupport "webrtc"
   ++ flag crashreporterSupport "crashreporter"
-  ++ lib.optional (!drmSupport) "--disable-eme"
 
   ++ (if debugBuild then [ "--enable-debug" "--enable-profiling" ]
                     else [ "--disable-debug" "--enable-optimize" ])

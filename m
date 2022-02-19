From: "work-in-progress-danny" <work-in-progress-danny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Starship prompt failing to build on MacOs
Date: Sat, 19 Feb 2022 11:01:50 +0000
Message-ID: <160876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160876
X-GitHub-Login: work-in-progress-danny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm new to Nix and the ecosystem and I'm trying to install all the packages I use in my dev environment.
When installing starship I get a build error which is still cryptic to me.

When I run `nix-env -iA nixpkgs.starship` attempting to install, the build fails and I get this output when I run `nix log /nix/store/qmj9qb3z5r2qizswvx443xd4xyayzv0n-starship-1.3.0.drv --extra-experimental-features nix-command`
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/dw6hqmr20l0niqs5kq112rzvxg8d58v2-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/rsi4ij6hhh53mzyhqwmkxhjjcl9qdxc9-starship-1.3.0-vendor.tar.gz
Finished cargoSetupPostUnpackHook
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-starship-1.3.0.drv-0/source//Cargo.lock and /private/tmp/nix-build-starship-1.3.0.drv-0/starship-1.3.0-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing cargoBuildHook
++ env CC_aarch64-apple-darwin=/nix/store/km02igh4pshp20d0wn89rf5jjfxcm8v5-clang-wrapper-11.1.0/bin/cc CXX_aarch64-apple-darwin=/nix/store/km02igh4pshp20d0wn89rf5jjfxcm8v5-clang-wrapper-11.1.0/bin/c++ CC_aarc
   Compiling libc v0.2.102
   Compiling autocfg v1.0.1
   Compiling version_check v0.9.3
   Compiling cfg-if v1.0.0
   Compiling proc-macro2 v1.0.29
   Compiling unicode-xid v0.2.2
   Compiling syn v1.0.76
   Compiling pkg-config v0.3.19
   Compiling memchr v2.4.1
   Compiling serde_derive v1.0.136
   Compiling serde v1.0.136
   Compiling typenum v1.14.0
   Compiling lazy_static v1.4.0
   Compiling crossbeam-utils v0.8.5
   Compiling tinyvec_macros v0.1.0
   Compiling matches v0.1.9
   Compiling log v0.4.14
   Compiling unicode-bidi v0.3.6
   Compiling percent-encoding v2.1.0
   Compiling ppv-lite86 v0.2.10
   Compiling crossbeam-epoch v0.9.5
   Compiling either v1.6.1
   Compiling bitflags v1.3.2
   Compiling hashbrown v0.11.2
   Compiling core-foundation-sys v0.7.0
   Compiling unicode-segmentation v1.9.0
   Compiling ucd-trie v0.1.3
   Compiling scopeguard v1.1.0
   Compiling rayon-core v1.9.1
   Compiling block v0.1.6
   Compiling unicode-width v0.1.9
   Compiling ahash v0.4.7
   Compiling maplit v1.0.2
   Compiling is_debug v1.0.1
   Compiling ryu v1.0.5
   Compiling strsim v0.10.0
   Compiling semver v1.0.5
   Compiling termcolor v1.1.2
   Compiling minimal-lexical v0.2.1
   Compiling serde_json v1.0.78
   Compiling starship-battery v0.7.9
   Compiling bytes v1.1.0
   Compiling regex-syntax v0.6.25
   Compiling linked-hash-map v0.5.4
   Compiling utf8-width v0.1.5
   Compiling itoa v1.0.1
   Compiling pathdiff v0.2.0
   Compiling once_cell v1.9.0
   Compiling urlencoding v2.1.0
   Compiling shell-words v1.1.0
   Compiling path-slash v0.1.4
   Compiling ansi_term v0.12.1
   Compiling local_ipaddress v0.1.3
   Compiling generic-array v0.14.4
   Compiling proc-macro-error-attr v1.0.4
   Compiling proc-macro-error v1.0.4
   Compiling unicase v2.6.0
   Compiling nom v7.1.0
   Compiling num-integer v0.1.44
   Compiling num-traits v0.2.14
   Compiling memoffset v0.6.4
   Compiling indexmap v1.8.0
   Compiling rayon v1.5.1
   Compiling tinyvec v1.4.0
   Compiling form_urlencoded v1.0.1
   Compiling itertools v0.10.1
   Compiling pest v2.1.3
   Compiling heck v0.3.3
   Compiling textwrap v0.14.2
   Compiling hashbrown v0.9.1
   Compiling yaml-rust v0.4.5
   Compiling byte-unit v4.0.13
   Compiling open v2.0.2
   Compiling unicode-normalization v0.1.19
   Compiling pest_meta v2.1.3
   Compiling os_str_bytes v6.0.0
   Compiling aho-corasick v0.7.18
   Compiling combine v4.6.3
   Compiling quick-xml v0.22.0
   Compiling quote v1.0.9
   Compiling crossbeam-channel v0.5.1
   Compiling jobserver v0.1.24
   Compiling time v0.1.44
   Compiling getrandom v0.2.3
   Compiling malloc_buf v0.0.6
   Compiling num_cpus v1.13.0
   Compiling atty v0.2.14
   Compiling dirs v1.0.5
   Compiling cpufeatures v0.2.1
   Compiling dirs-sys-next v0.1.2
   Compiling mach v0.3.2
   Compiling core-foundation v0.7.0
   Compiling gethostname v0.2.2
   Compiling which v4.2.4
   Compiling terminal_size v0.1.17
   Compiling idna v0.2.3
   Compiling nix v0.23.1
   Compiling regex v1.5.4
   Compiling cc v1.0.70
   Compiling process_control v3.2.1
   Compiling uom v0.30.0
   Compiling rand_core v0.6.3
   Compiling objc v0.2.7
   Compiling directories-next v2.0.0
   Compiling versions v4.0.0
   Compiling crossbeam-deque v0.8.1
   Compiling block-buffer v0.10.0
   Compiling crypto-common v0.1.0
   Compiling url v2.2.2
   Compiling chrono v0.4.19
   Compiling rand_chacha v0.3.1
   Compiling objc_id v0.1.1
   Compiling libz-sys v1.1.3
   Compiling libgit2-sys v0.12.26+1.3.0
   Compiling mac-notification-sys v0.3.0
   Compiling sys-info v0.9.1
   Compiling digest v0.10.0
   Compiling pest_generator v2.1.3
   Compiling rand v0.8.4
   Compiling objc-foundation v0.1.1
   Compiling sha-1 v0.10.0
   Compiling dlv-list v0.2.3
   Compiling clap_derive v3.0.0
   Compiling starship_module_config_derive v0.2.1 (/private/tmp/nix-build-starship-1.3.0.drv-0/source/starship_module_config_derive)
   Compiling pest_derive v2.1.0
   Compiling ordered-multimap v0.3.1
   Compiling rust-ini v0.17.0
The following warnings were emitted during compilation:

warning: /nix/store/lfsd0c96b0ckaxgdchgdds5ixf0rpy44-libobjc-11.0.0/include/objc/module.modulemap:1:8: error: redefinition of module 'ObjectiveC'
warning: module ObjectiveC [system] [extern_c] {
warning:        ^
warning: /nix/store/s08r4iph68fdhvlc9fpniq1xi5k02w97-libobjc-11.0.0/include/objc/module.modulemap:1:8: note: previously defined here
warning: module ObjectiveC [system] [extern_c] {
warning:        ^
warning: /nix/store/kb9lrwksbcb2br2n5srgvwhnklqx2slk-libSystem-11.0.0/include/xpc/module.modulemap:1:8: error: redefinition of module 'XPC'
warning: module XPC [system] [extern_c] {
warning:        ^
warning: /nix/store/vb38d7pzcvp4h6w8bk7hwfckx20g9qgm-apple-lib-xpc/include/xpc/module.modulemap:1:8: note: previously defined here
warning: module XPC [system] [extern_c] {
warning:        ^
warning: While building module 'Foundation' imported from objc/notify.h:1:
warning: While building module 'CoreFoundation' imported from /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/Foundation.h:6:
warning: In file included from <module-includes>:1:
warning: In file included from /nix/store/01yba9h37hpw0z5s70pfplyd4ghmzjnv-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:
warning: In file included from /nix/store/01yba9h37hpw0z5s70pfplyd4ghmzjnv-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:
warning: /nix/store/01yba9h37hpw0z5s70pfplyd4ghmzjnv-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:20:10: fatal error: could not build module 'Dispatch'
warning: #include <dispatch/dispatch.h>
warning:  ~~~~~~~~^
warning: While building module 'Foundation' imported from objc/notify.h:1:
warning: In file included from <module-includes>:1:
warning: /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/Foundation.h:6:10: fatal error: could not build module 'CoreFoundation'
warning: #include <CoreFoundation/CoreFoundation.h>
warning:  ~~~~~~~~^
warning: While building module 'Foundation' imported from objc/notify.h:1:
warning: While building module 'CoreGraphics' imported from /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSGeometry.h:9:
warning: In file included from <module-includes>:1:
warning: In file included from /nix/store/fiimlh3gj1sdr2n3khxqy99dvvzqg3pn-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CoreGraphics.h:8:
warning: /nix/store/fiimlh3gj1sdr2n3khxqy99dvvzqg3pn-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h:12:10: fatal error: could not build module 'CoreFoundation'
warning: #include <CoreFoundation/CFBase.h>
warning:  ~~~~~~~~^
warning: While building module 'Foundation' imported from objc/notify.h:1:
warning: While building module 'CoreGraphics' imported from /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSGeometry.h:9:
warning: While building module 'IOKit' imported from /nix/store/fiimlh3gj1sdr2n3khxqy99dvvzqg3pn-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGDisplayConfiguration.h:
warning: In file included from <module-includes>:4:
warning: /nix/store/vdwk5bz75dfk6rlkxns59vml7m49fs8b-apple-framework-IOKit-11.0.0/Library/Frameworks/IOKit.framework/Headers/IOCFBundle.h:26:10: fatal error: could not build module 'CoreFoundation'
warning: #include <CoreFoundation/CoreFoundation.h>
warning:  ~~~~~~~~^
warning: While building module 'Foundation' imported from objc/notify.h:1:
warning: While building module 'Security' imported from /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSURLCredential.h:9:
warning: In file included from <module-includes>:1:
warning: In file included from /nix/store/46fa5qhxc3cafslfs10dqp3ab1vks55g-apple-framework-Security-11.0.0/Library/Frameworks/Security.framework/Headers/Security.h:27:
warning: /nix/store/46fa5qhxc3cafslfs10dqp3ab1vks55g-apple-framework-Security-11.0.0/Library/Frameworks/Security.framework/Headers/SecBase.h:28:10: fatal error: could not build module 'CoreFoundation'
warning: #include <CoreFoundation/CFBase.h>
warning:  ~~~~~~~~^
warning: While building module 'Foundation' imported from objc/notify.h:1:
warning: While building module 'Security' imported from /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSURLCredential.h:9:
warning: While building module 'XPC' imported from /nix/store/46fa5qhxc3cafslfs10dqp3ab1vks55g-apple-framework-Security-11.0.0/Library/Frameworks/Security.framework/Headers/SecCode.h:35:
warning: /nix/store/lfsd0c96b0ckaxgdchgdds5ixf0rpy44-libobjc-11.0.0/include/objc/module.modulemap:1:8: error: redefinition of module 'ObjectiveC'
warning: module ObjectiveC [system] [extern_c] {
warning:        ^
warning: /nix/store/s08r4iph68fdhvlc9fpniq1xi5k02w97-libobjc-11.0.0/include/objc/module.modulemap:1:8: note: previously defined here
warning: module ObjectiveC [system] [extern_c] {
warning:        ^
warning: While building module 'Foundation' imported from objc/notify.h:1:
warning: While building module 'Security' imported from /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSURLCredential.h:9:
warning: While building module 'XPC' imported from /nix/store/46fa5qhxc3cafslfs10dqp3ab1vks55g-apple-framework-Security-11.0.0/Library/Frameworks/Security.framework/Headers/SecCode.h:35:
warning: In file included from <module-includes>:1:
warning: /nix/store/vb38d7pzcvp4h6w8bk7hwfckx20g9qgm-apple-lib-xpc/include/xpc/xpc.h:7:10: fatal error: could not build module 'Dispatch'
warning: #include <dispatch/dispatch.h>
warning:  ~~~~~~~~^
warning: While building module 'Foundation' imported from objc/notify.h:1:
warning: While building module 'CoreServices' imported from /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSURLError.h:15:
warning: In file included from <module-includes>:1:
warning: /nix/store/za8im9vfw13d73yfyxz50slga8hkp1kv-apple-framework-CoreServices-11.0.0/Library/Frameworks/CoreServices.framework/Headers/CoreServices.h:19:10: fatal error: could not build module 'CoreFounda
warning: #include <CoreFoundation/CoreFoundation.h>
warning:  ~~~~~~~~^
warning: While building module 'Foundation' imported from objc/notify.h:1:
warning: While building module 'CoreServices' imported from /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSURLError.h:15:
warning: While building module 'DiskArbitration' imported from /nix/store/za8im9vfw13d73yfyxz50slga8hkp1kv-apple-framework-CoreServices-11.0.0/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.f
warning: In file included from <module-includes>:1:
warning: /nix/store/bx8h4bl5fh5f3a639paykpz50cr8nfj6-apple-framework-DiskArbitration-11.0.0/Library/Frameworks/DiskArbitration.framework/Headers/DiskArbitration.h:27:10: fatal error: could not build module 'C
warning: #include <CoreFoundation/CoreFoundation.h>
warning:  ~~~~~~~~^
warning: While building module 'Foundation' imported from objc/notify.h:1:
warning: While building module 'CoreServices' imported from /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSURLError.h:15:
warning: While building module 'CFNetwork' imported from /nix/store/za8im9vfw13d73yfyxz50slga8hkp1kv-apple-framework-CoreServices-11.0.0/Library/Frameworks/CoreServices.framework/Headers/CoreServices.h:31:
warning: In file included from <module-includes>:1:
warning: /nix/store/dkr5w4p0pbrkvw9q1iamvq7f21sg779p-apple-framework-CFNetwork-11.0.0/Library/Frameworks/CFNetwork.framework/Headers/CFNetwork.h:18:10: fatal error: could not build module 'CoreFoundation'
warning: #include <CoreFoundation/CoreFoundation.h>
warning:  ~~~~~~~~^
warning: While building module 'Foundation' imported from objc/notify.h:1:
warning: While building module 'ApplicationServices' imported from /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDes
warning: In file included from <module-includes>:1:
warning: /nix/store/fhbjgn2qsajqd6w1bb4b02y1mw88kviq-apple-framework-ApplicationServices-11.0.0/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h:23:10: fatal error: could not bui
warning: #include <CoreServices/CoreServices.h>
warning:  ~~~~~~~~^
warning: While building module 'Foundation' imported from objc/notify.h:1:
warning: While building module 'ApplicationServices' imported from /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDes
warning: While building module 'CoreText' imported from /nix/store/fhbjgn2qsajqd6w1bb4b02y1mw88kviq-apple-framework-ApplicationServices-11.0.0/Library/Frameworks/ApplicationServices.framework/Frameworks/ATS.f
warning: In file included from <module-includes>:1:
warning: In file included from /nix/store/i5c7samchv65agdxgvzcx675n4xym6c2-apple-framework-CoreText-11.0.0/Library/Frameworks/CoreText.framework/Headers/CoreText.h:20:
warning: In file included from /nix/store/i5c7samchv65agdxgvzcx675n4xym6c2-apple-framework-CoreText-11.0.0/Library/Frameworks/CoreText.framework/Headers/CTFont.h:20:
warning: In file included from /nix/store/i5c7samchv65agdxgvzcx675n4xym6c2-apple-framework-CoreText-11.0.0/Library/Frameworks/CoreText.framework/Headers/CTFontDescriptor.h:20:
warning: /nix/store/i5c7samchv65agdxgvzcx675n4xym6c2-apple-framework-CoreText-11.0.0/Library/Frameworks/CoreText.framework/Headers/CTFontTraits.h:14:10: fatal error: could not build module 'CoreFoundation'
warning: #include <CoreFoundation/CoreFoundation.h>
warning:  ~~~~~~~~^
warning: While building module 'Foundation' imported from objc/notify.h:1:
warning: While building module 'ApplicationServices' imported from /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDes
warning: While building module 'ColorSync' imported from /nix/store/fhbjgn2qsajqd6w1bb4b02y1mw88kviq-apple-framework-ApplicationServices-11.0.0/Library/Frameworks/ApplicationServices.framework/Headers/Applica
warning: In file included from <module-includes>:1:
warning: In file included from /nix/store/pb3jgfhwm06zaqy4566j5dn9qjgjg1nc-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSync.h:10:
warning: /nix/store/pb3jgfhwm06zaqy4566j5dn9qjgjg1nc-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:12:10: fatal error: could not build module 'CoreFoundation'
warning: #include <CoreFoundation/CoreFoundation.h>
warning:  ~~~~~~~~^
warning: While building module 'Foundation' imported from objc/notify.h:1:
warning: While building module 'ApplicationServices' imported from /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDes
warning: While building module 'ImageIO' imported from /nix/store/fhbjgn2qsajqd6w1bb4b02y1mw88kviq-apple-framework-ApplicationServices-11.0.0/Library/Frameworks/ApplicationServices.framework/Headers/Applicati
warning: In file included from <module-includes>:1:
warning: In file included from /nix/store/zhcbihlkixfg9cr53bsl6jyg07wy797m-apple-framework-ImageIO-11.0.0/Library/Frameworks/ImageIO.framework/Headers/ImageIO.h:10:
warning: /nix/store/zhcbihlkixfg9cr53bsl6jyg07wy797m-apple-framework-ImageIO-11.0.0/Library/Frameworks/ImageIO.framework/Headers/ImageIOBase.h:16:10: fatal error: could not build module 'CoreFoundation'
warning: #include <CoreFoundation/CoreFoundation.h>
warning:  ~~~~~~~~^
warning: In file included from objc/notify.m:1:
warning: objc/notify.h:1:9: fatal error: could not build module 'Foundation'
warning: #import <Foundation/Foundation.h>
warning:  ~~~~~~~^
warning: 17 errors generated.

error: failed to run custom build command for `mac-notification-sys v0.3.0`

Caused by:
  process didn't exit successfully: `/private/tmp/nix-build-starship-1.3.0.drv-0/source/target/release/build/mac-notification-sys-00bbbf594b92f79f/build-script-build` (exit status: 1)
  --- stdout
  TARGET = Some("aarch64-apple-darwin")
  OPT_LEVEL = Some("3")
  HOST = Some("aarch64-apple-darwin")
  CC_aarch64-apple-darwin = Some("/nix/store/km02igh4pshp20d0wn89rf5jjfxcm8v5-clang-wrapper-11.1.0/bin/cc")
  CFLAGS_aarch64-apple-darwin = None
  CFLAGS_aarch64_apple_darwin = None
  HOST_CFLAGS = None
  CFLAGS = None
  CRATE_CC_NO_DEFAULTS = None
  DEBUG = Some("false")
  CARGO_CFG_TARGET_FEATURE = None
  running: "/nix/store/km02igh4pshp20d0wn89rf5jjfxcm8v5-clang-wrapper-11.1.0/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-arch" "arm64" "-fmodules" "-o" "/private/tmp/nix-build-starship-1.3
  cargo:warning=/nix/store/lfsd0c96b0ckaxgdchgdds5ixf0rpy44-libobjc-11.0.0/include/objc/module.modulemap:1:8: error: redefinition of module 'ObjectiveC'
  cargo:warning=module ObjectiveC [system] [extern_c] {
  cargo:warning=       ^
  cargo:warning=/nix/store/s08r4iph68fdhvlc9fpniq1xi5k02w97-libobjc-11.0.0/include/objc/module.modulemap:1:8: note: previously defined here
  cargo:warning=module ObjectiveC [system] [extern_c] {
  cargo:warning=       ^
  cargo:warning=/nix/store/kb9lrwksbcb2br2n5srgvwhnklqx2slk-libSystem-11.0.0/include/xpc/module.modulemap:1:8: error: redefinition of module 'XPC'
  cargo:warning=module XPC [system] [extern_c] {
  cargo:warning=       ^
  cargo:warning=/nix/store/vb38d7pzcvp4h6w8bk7hwfckx20g9qgm-apple-lib-xpc/include/xpc/module.modulemap:1:8: note: previously defined here
  cargo:warning=module XPC [system] [extern_c] {
  cargo:warning=       ^
  cargo:warning=While building module 'Foundation' imported from objc/notify.h:1:
  cargo:warning=While building module 'CoreFoundation' imported from /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/Foundation.h:
  cargo:warning=In file included from <module-includes>:1:
  cargo:warning=In file included from /nix/store/01yba9h37hpw0z5s70pfplyd4ghmzjnv-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:
  cargo:warning=In file included from /nix/store/01yba9h37hpw0z5s70pfplyd4ghmzjnv-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:17:
  cargo:warning=/nix/store/01yba9h37hpw0z5s70pfplyd4ghmzjnv-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:20:10: fatal error: could not build module 'Dis
  cargo:warning=#include <dispatch/dispatch.h>
  cargo:warning= ~~~~~~~~^
  cargo:warning=While building module 'Foundation' imported from objc/notify.h:1:
  cargo:warning=In file included from <module-includes>:1:
  cargo:warning=/nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/Foundation.h:6:10: fatal error: could not build module 'CoreFounda
  cargo:warning=#include <CoreFoundation/CoreFoundation.h>
  cargo:warning= ~~~~~~~~^
  cargo:warning=While building module 'Foundation' imported from objc/notify.h:1:
  cargo:warning=While building module 'CoreGraphics' imported from /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSGeometry.h:9:
  cargo:warning=In file included from <module-includes>:1:
  cargo:warning=In file included from /nix/store/fiimlh3gj1sdr2n3khxqy99dvvzqg3pn-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CoreGraphics.h:8:
  cargo:warning=/nix/store/fiimlh3gj1sdr2n3khxqy99dvvzqg3pn-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h:12:10: fatal error: could not build module 'CoreFound
  cargo:warning=#include <CoreFoundation/CFBase.h>
  cargo:warning= ~~~~~~~~^
  cargo:warning=While building module 'Foundation' imported from objc/notify.h:1:
  cargo:warning=While building module 'CoreGraphics' imported from /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSGeometry.h:9:
  cargo:warning=While building module 'IOKit' imported from /nix/store/fiimlh3gj1sdr2n3khxqy99dvvzqg3pn-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGDisplayConfigura
  cargo:warning=In file included from <module-includes>:4:
  cargo:warning=/nix/store/vdwk5bz75dfk6rlkxns59vml7m49fs8b-apple-framework-IOKit-11.0.0/Library/Frameworks/IOKit.framework/Headers/IOCFBundle.h:26:10: fatal error: could not build module 'CoreFoundation'
  cargo:warning=#include <CoreFoundation/CoreFoundation.h>
  cargo:warning= ~~~~~~~~^
  cargo:warning=While building module 'Foundation' imported from objc/notify.h:1:
  cargo:warning=While building module 'Security' imported from /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSURLCredential.h:9
  cargo:warning=In file included from <module-includes>:1:
  cargo:warning=In file included from /nix/store/46fa5qhxc3cafslfs10dqp3ab1vks55g-apple-framework-Security-11.0.0/Library/Frameworks/Security.framework/Headers/Security.h:27:
  cargo:warning=/nix/store/46fa5qhxc3cafslfs10dqp3ab1vks55g-apple-framework-Security-11.0.0/Library/Frameworks/Security.framework/Headers/SecBase.h:28:10: fatal error: could not build module 'CoreFoundation'
  cargo:warning=#include <CoreFoundation/CFBase.h>
  cargo:warning= ~~~~~~~~^
  cargo:warning=While building module 'Foundation' imported from objc/notify.h:1:
  cargo:warning=While building module 'Security' imported from /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSURLCredential.h:9
  cargo:warning=While building module 'XPC' imported from /nix/store/46fa5qhxc3cafslfs10dqp3ab1vks55g-apple-framework-Security-11.0.0/Library/Frameworks/Security.framework/Headers/SecCode.h:35:
  cargo:warning=/nix/store/lfsd0c96b0ckaxgdchgdds5ixf0rpy44-libobjc-11.0.0/include/objc/module.modulemap:1:8: error: redefinition of module 'ObjectiveC'
  cargo:warning=module ObjectiveC [system] [extern_c] {
  cargo:warning=       ^
  cargo:warning=/nix/store/s08r4iph68fdhvlc9fpniq1xi5k02w97-libobjc-11.0.0/include/objc/module.modulemap:1:8: note: previously defined here
  cargo:warning=module ObjectiveC [system] [extern_c] {
  cargo:warning=       ^
  cargo:warning=While building module 'Foundation' imported from objc/notify.h:1:
  cargo:warning=While building module 'Security' imported from /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSURLCredential.h:9
  cargo:warning=While building module 'XPC' imported from /nix/store/46fa5qhxc3cafslfs10dqp3ab1vks55g-apple-framework-Security-11.0.0/Library/Frameworks/Security.framework/Headers/SecCode.h:35:
  cargo:warning=In file included from <module-includes>:1:
  cargo:warning=/nix/store/vb38d7pzcvp4h6w8bk7hwfckx20g9qgm-apple-lib-xpc/include/xpc/xpc.h:7:10: fatal error: could not build module 'Dispatch'
  cargo:warning=#include <dispatch/dispatch.h>
  cargo:warning= ~~~~~~~~^
  cargo:warning=While building module 'Foundation' imported from objc/notify.h:1:
  cargo:warning=While building module 'CoreServices' imported from /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSURLError.h:15
  cargo:warning=In file included from <module-includes>:1:
  cargo:warning=/nix/store/za8im9vfw13d73yfyxz50slga8hkp1kv-apple-framework-CoreServices-11.0.0/Library/Frameworks/CoreServices.framework/Headers/CoreServices.h:19:10: fatal error: could not build module 'Cor
  cargo:warning=#include <CoreFoundation/CoreFoundation.h>
  cargo:warning= ~~~~~~~~^
  cargo:warning=While building module 'Foundation' imported from objc/notify.h:1:
  cargo:warning=While building module 'CoreServices' imported from /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSURLError.h:15
  cargo:warning=While building module 'DiskArbitration' imported from /nix/store/za8im9vfw13d73yfyxz50slga8hkp1kv-apple-framework-CoreServices-11.0.0/Library/Frameworks/CoreServices.framework/Frameworks/Carbo
  cargo:warning=In file included from <module-includes>:1:
  cargo:warning=/nix/store/bx8h4bl5fh5f3a639paykpz50cr8nfj6-apple-framework-DiskArbitration-11.0.0/Library/Frameworks/DiskArbitration.framework/Headers/DiskArbitration.h:27:10: fatal error: could not build mo
  cargo:warning=#include <CoreFoundation/CoreFoundation.h>
  cargo:warning= ~~~~~~~~^
  cargo:warning=While building module 'Foundation' imported from objc/notify.h:1:
  cargo:warning=While building module 'CoreServices' imported from /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSURLError.h:15
  cargo:warning=While building module 'CFNetwork' imported from /nix/store/za8im9vfw13d73yfyxz50slga8hkp1kv-apple-framework-CoreServices-11.0.0/Library/Frameworks/CoreServices.framework/Headers/CoreServices.h
  cargo:warning=In file included from <module-includes>:1:
  cargo:warning=/nix/store/dkr5w4p0pbrkvw9q1iamvq7f21sg779p-apple-framework-CFNetwork-11.0.0/Library/Frameworks/CFNetwork.framework/Headers/CFNetwork.h:18:10: fatal error: could not build module 'CoreFoundati
  cargo:warning=#include <CoreFoundation/CoreFoundation.h>
  cargo:warning= ~~~~~~~~^
  cargo:warning=While building module 'Foundation' imported from objc/notify.h:1:
  cargo:warning=While building module 'ApplicationServices' imported from /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSAppleE
  cargo:warning=In file included from <module-includes>:1:
  cargo:warning=/nix/store/fhbjgn2qsajqd6w1bb4b02y1mw88kviq-apple-framework-ApplicationServices-11.0.0/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h:23:10: fatal error: could
  cargo:warning=#include <CoreServices/CoreServices.h>
  cargo:warning= ~~~~~~~~^
  cargo:warning=While building module 'Foundation' imported from objc/notify.h:1:
  cargo:warning=While building module 'ApplicationServices' imported from /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSAppleE
  cargo:warning=While building module 'CoreText' imported from /nix/store/fhbjgn2qsajqd6w1bb4b02y1mw88kviq-apple-framework-ApplicationServices-11.0.0/Library/Frameworks/ApplicationServices.framework/Framework
  cargo:warning=In file included from <module-includes>:1:
  cargo:warning=In file included from /nix/store/i5c7samchv65agdxgvzcx675n4xym6c2-apple-framework-CoreText-11.0.0/Library/Frameworks/CoreText.framework/Headers/CoreText.h:20:
  cargo:warning=In file included from /nix/store/i5c7samchv65agdxgvzcx675n4xym6c2-apple-framework-CoreText-11.0.0/Library/Frameworks/CoreText.framework/Headers/CTFont.h:20:
  cargo:warning=In file included from /nix/store/i5c7samchv65agdxgvzcx675n4xym6c2-apple-framework-CoreText-11.0.0/Library/Frameworks/CoreText.framework/Headers/CTFontDescriptor.h:20:
  cargo:warning=/nix/store/i5c7samchv65agdxgvzcx675n4xym6c2-apple-framework-CoreText-11.0.0/Library/Frameworks/CoreText.framework/Headers/CTFontTraits.h:14:10: fatal error: could not build module 'CoreFoundat
  cargo:warning=#include <CoreFoundation/CoreFoundation.h>
  cargo:warning= ~~~~~~~~^
  cargo:warning=While building module 'Foundation' imported from objc/notify.h:1:
  cargo:warning=While building module 'ApplicationServices' imported from /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSAppleE
  cargo:warning=While building module 'ColorSync' imported from /nix/store/fhbjgn2qsajqd6w1bb4b02y1mw88kviq-apple-framework-ApplicationServices-11.0.0/Library/Frameworks/ApplicationServices.framework/Headers/
  cargo:warning=In file included from <module-includes>:1:
  cargo:warning=In file included from /nix/store/pb3jgfhwm06zaqy4566j5dn9qjgjg1nc-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSync.h:10:
  cargo:warning=/nix/store/pb3jgfhwm06zaqy4566j5dn9qjgjg1nc-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:12:10: fatal error: could not build module 'CoreFoun
  cargo:warning=#include <CoreFoundation/CoreFoundation.h>
  cargo:warning= ~~~~~~~~^
  cargo:warning=While building module 'Foundation' imported from objc/notify.h:1:
  cargo:warning=While building module 'ApplicationServices' imported from /nix/store/04lkshfgbkask88qyijjla9kw7fcqn2s-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSAppleE
  cargo:warning=While building module 'ImageIO' imported from /nix/store/fhbjgn2qsajqd6w1bb4b02y1mw88kviq-apple-framework-ApplicationServices-11.0.0/Library/Frameworks/ApplicationServices.framework/Headers/Ap
  cargo:warning=In file included from <module-includes>:1:
  cargo:warning=In file included from /nix/store/zhcbihlkixfg9cr53bsl6jyg07wy797m-apple-framework-ImageIO-11.0.0/Library/Frameworks/ImageIO.framework/Headers/ImageIO.h:10:
  cargo:warning=/nix/store/zhcbihlkixfg9cr53bsl6jyg07wy797m-apple-framework-ImageIO-11.0.0/Library/Frameworks/ImageIO.framework/Headers/ImageIOBase.h:16:10: fatal error: could not build module 'CoreFoundation
  cargo:warning=#include <CoreFoundation/CoreFoundation.h>
  cargo:warning= ~~~~~~~~^
  cargo:warning=In file included from objc/notify.m:1:
  cargo:warning=objc/notify.h:1:9: fatal error: could not build module 'Foundation'
  cargo:warning=#import <Foundation/Foundation.h>
  cargo:warning= ~~~~~~~^
  cargo:warning=17 errors generated.
  exit status: 1

  --- stderr


  error occurred: Command "/nix/store/km02igh4pshp20d0wn89rf5jjfxcm8v5-clang-wrapper-11.1.0/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-arch" "arm64" "-fmodules" "-o" "/private/tmp/nix-bui


warning: build failed, waiting for other jobs to finish...
error: build failed
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nix-env -iA nixpkgs.starship`

### Expected behavior

Starship to install out-of-the-box

### Notify maintainers

@bbigras @Frostman @marsam @davidtwco @Br1ght0ne

Sorry if you're not a maintainer I guessed your Github usernames from the starship package "maintainers" section [here](https://search.nixos.org/packages?channel=21.11&show=starship&from=0&size=50&sort=relevance&type=packages&query=starship)

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.1.0, macOS 12.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160876

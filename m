From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpv: enable swift support
Date: Tue, 07 Feb 2023 02:31:44 +0000
Message-ID: <214944.c1420108646@nixpkgs.nixlore.dev>
In-Reply-To: <214944@nixpkgs.nixlore.dev>
References: <214944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214944#issuecomment-1420108646
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error log on x86_64-darwin is different before and after commit https://github.com/NixOS/nixpkgs/pull/214944/commits/64bce1df1712a8731a810e1adf7281bce22038e8

Before(https://logs.nix.ci/?key=nixos/nixpkgs.214944&attempt_id=5ab1c3e7-d414-4bbe-9a9a-0bce635c1dc4):
```
[21/452] Generating generated/osdep/swift_targets with a custom command
FAILED: generated/osdep/macOS_swift.swiftmodule generated/osdep/macOS_swift.h generated/osdep/macOS_swift.o 
/nix/store/5mldrl986vi6b8lk3gdw8r5mjxqx5i9j-swift-wrapper-5.7.3/bin/swift -frontend -c -sdk /nix/store/bfgqhz5n5ad83h9bqxzvhz158fb03vyz-SDKs/MacOSX10.12.sdk -enable-objc-interop -emit-objc-header -parse-as-library -O -D HAVE_MACOS_10_11_FEATURES -module-name macOS_swift -emit-module-path generated/osdep/macOS_swift.swiftmodule -import-objc-header /private/tmp/nix-build-mpv-0.35.1.drv-0/source/osdep/macOS_swift_bridge.h -emit-objc-header-path generated/osdep/macOS_swift.h -o generated/osdep/macOS_swift.o ../osdep/macos/libmpv_helper.swift ../osdep/macos/log_helper.swift ../osdep/macos/mpv_helper.swift ../osdep/macos/swift_compat.swift ../osdep/macos/swift_extensions.swift ../video/out/mac/common.swift ../video/out/mac/title_bar.swift ../video/out/mac/view.swift ../video/out/mac/window.swift ../video/out/cocoa_cb_common.swift ../video/out/mac/gl_layer.swift ../osdep/macos/remote_command_center.swift -I. -I/private/tmp/nix-build-mpv-0.35.1.drv-0/source
../osdep/macos/libmpv_helper.swift:18:8: error: no such module 'Cocoa'
import Cocoa
       ^
Please submit a bug report (https://swift.org/contributing/#reporting-bugs) and include the project and the crash backtrace.
```
After(https://logs.nix.ci/?key=nixos/nixpkgs.214944&attempt_id=76802592-760c-47e1-9141-4465b7c78f4c):
```
[21/452] Generating generated/osdep/swift_targets with a custom command
FAILED: generated/osdep/macOS_swift.swiftmodule generated/osdep/macOS_swift.h generated/osdep/macOS_swift.o 
/nix/store/5mldrl986vi6b8lk3gdw8r5mjxqx5i9j-swift-wrapper-5.7.3/bin/swift -frontend -c -sdk /nix/store/y421982rvq7fwfcygxhwala06fxq4sdm-SDKs/MacOSX11.0.sdk -enable-objc-interop -emit-objc-header -parse-as-library -O -D HAVE_MACOS_10_11_FEATURES -D HAVE_MACOS_10_14_FEATURES -module-name macOS_swift -emit-module-path generated/osdep/macOS_swift.swiftmodule -import-objc-header /private/tmp/nix-build-mpv-0.35.1.drv-0/source/osdep/macOS_swift_bridge.h -emit-objc-header-path generated/osdep/macOS_swift.h -o generated/osdep/macOS_swift.o ../osdep/macos/libmpv_helper.swift ../osdep/macos/log_helper.swift ../osdep/macos/mpv_helper.swift ../osdep/macos/swift_compat.swift ../osdep/macos/swift_extensions.swift ../video/out/mac/common.swift ../video/out/mac/title_bar.swift ../video/out/mac/view.swift ../video/out/mac/window.swift ../video/out/cocoa_cb_common.swift ../video/out/mac/gl_layer.swift ../osdep/macos/remote_command_center.swift -I. -I/private/tmp/nix-build-mpv-0.35.1.drv-0/source
<module-includes>:1:9: note: in file included from <module-includes>:1:
#import "Headers/OpenGL.h"
        ^
/nix/store/7i2mvhisb2wnjcvc9jvzlxn78mlsiazq-apple-framework-OpenGL-11.0.0/Library/Frameworks/OpenGL.framework/Headers/OpenGL.h:31:147: error: pasting formed '__MAC_10.0', an invalid preprocessing token
extern CGLError CGLChoosePixelFormat(const CGLPixelFormatAttribute *attribs, CGLPixelFormatObj OPENGL_NULLABLE * OPENGL_NONNULL pix, GLint *npix) OPENGL_DEPRECATED(10.0, 10.14);
                                                                                                                                                  ^
/nix/store/xgb5hzizdmrh83672gxn5llx74vqz0r3-apple-framework-OpenGL/Library/Frameworks/OpenGL.framework/Headers/OpenGLAvailability.h:11:74: note: expanded from macro 'OPENGL_DEPRECATED'
#define OPENGL_DEPRECATED(from, to) __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_##from, __MAC_##to, __IPHONE_NA, __IPHONE_NA)
                                                                         ^
```
I can reproduce the same error using `nix build .#legacyPackages.x86_64-darwin.mpv` on a aarch64-darwin machine.

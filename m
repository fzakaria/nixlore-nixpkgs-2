From: "JonBoyleCoding" <JonBoyleCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `obs-studio` Browser Source - Hardware Acceleration not Enabled
Date: Sat, 07 Oct 2023 18:49:45 +0000
Message-ID: <226468.c1751793235@nixpkgs.nixlore.dev>
In-Reply-To: <226468@nixpkgs.nixlore.dev>
References: <226468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226468#issuecomment-1751793235
X-GitHub-Login: JonBoyleCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the work done on this - however I'm still having the issue with 29.1.3 from unstable branch.

I start obs with `obs --verbose --enable-gpu --use-gl=egl` as mentioned above and have essentially the same output in the screenshot (differences being date/os version etc.).

I get a few warnings about vulkan not being found, same as when @wozeparrot first tested. I think I have the relevant parts here with a few more details about the machine:

```
obs --verbose --enable-gpu --use-gl=egl
...
info: Command Line Arguments: --verbose --enable-gpu --use-gl=egl
info: Using EGL/X11
info: CPU Name: AMD Ryzen 7 3700X 8-Core Processor
info: CPU Speed: 4159.391MHz
info: Physical Cores: 8, Logical Cores: 16
info: Physical Memory: 64247MB Total, 40256MB Free
info: Kernel Version: Linux 6.1.55
info: Distribution: NixOS "23.05"
info: Desktop Environment: LeftWM (none+leftwm)
info: Session Type: x11
info: Window System: X11.0, Vendor: The X.Org Foundation, Version: 1.21.1
...
info: Qt Version: 6.5.2 (runtime), 6.5.2 (compiled)
info: Portable mode: false
debug: Attempted path: share/obs/obs-studio/themes/Dark/no_sources.svg
debug: Attempted path: /nix/store/f5w0zkayadzbw0130bf0h5l7i8p2dq4p-obs-studio-29.1.3/share/obs/obs-studio/themes/Dark/no_sources.svg
info: OBS 29.1.3 (linux)
...
info: ---------------------------------
info: Initializing OpenGL...
debug: Created EGLDisplay 0x2769e30
info: Loading up OpenGL on adapter NVIDIA Corporation NVIDIA GeForce RTX 2080 SUPER/PCIe/SSE2
info: OpenGL loaded successfully, version 3.3.0 NVIDIA 535.86.05, shading language 3.30 NVIDIA via Cg compiler
info: ---------------------------------
info: video settings reset:
	base resolution:   1920x1080
	output resolution: 1920x1080
	downscale filter:  Bicubic
	fps:               60/1
	format:            NV12
	YUV mode:          Rec. 709/Partial
info: NV12 texture support not available
info: P010 texture support not available
...
debug: ---------------------------------
debug: Loading module: obs-browser.so
info: [obs-browser]: Version 2.21.1
info: [obs-browser]: CEF Version 116.0.5845.190 (runtime), 116.0.24+g5332865+chromium-116.0.5845.190 (compiled)
debug: ---------------------------------
...
info: All scene data cleared
info: ------------------------------------------------
debug: private source 'Cut' (cut_transition) created
debug: private source 'Fade' (fade_transition) created
debug: source 'Scene' (scene) created
debug: source 'GPU Browser' (browser_source) created
info: Switched to scene 'Scene'
info: ------------------------------------------------
info: Loaded scenes:
info: - scene 'Scene':
info:     - source: 'GPU Browser' (browser_source)
info: ------------------------------------------------

(obs:171631): Gtk-WARNING **: 19:23:47.037: gtk_disable_setlocale() must be called before gtk_init()
debug: Attempted path: share/obs/obs-studio/images/overflow.png
debug: Attempted path: /nix/store/f5w0zkayadzbw0130bf0h5l7i8p2dq4p-obs-studio-29.1.3/share/obs/obs-studio/images/overflow.png
[1007/192347.184613:FATAL:gpu_init.cc(497)] Passthrough is not supported, GL is egl, ANGLE is
[1007/192347.967150:FATAL:gpu_init.cc(497)] Passthrough is not supported, GL is egl, ANGLE is
[1007/192348.733690:FATAL:gpu_init.cc(497)] Passthrough is not supported, GL is egl, ANGLE is
Warning: DiscoverDefaultPhysicalDevices is deprecated. Call EnumerateAdapters or RequestAdapter instead.
Warning: Couldn't load Vulkan. Searched /nix/store/f5w0zkayadzbw0130bf0h5l7i8p2dq4p-obs-studio-29.1.3/lib/obs-plugins/libvulkan.so.1, /nix/store/f5w0zkayadzbw0130bf0h5l7i8p2dq4p-obs-studio-29.1.3/lib/obs-plugins/libvulkan.so.1, /nix/store/f5w0zkayadzbw0130bf0h5l7i8p2dq4p-obs-studio-29.1.3/lib/obs-plugins/libvulkan.so.1, libvulkan.so.1.
    at operator() (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:265)
    at Initialize (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:270)
    at Create (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:232)
    at operator() (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:479)

Warning: Couldn't load Vulkan. Searched /nix/store/f5w0zkayadzbw0130bf0h5l7i8p2dq4p-obs-studio-29.1.3/lib/obs-plugins/libvk_swiftshader.so, /nix/store/f5w0zkayadzbw0130bf0h5l7i8p2dq4p-obs-studio-29.1.3/lib/obs-plugins/libvk_swiftshader.so, /nix/store/f5w0zkayadzbw0130bf0h5l7i8p2dq4p-obs-studio-29.1.3/lib/obs-plugins/libvk_swiftshader.so, libvk_swiftshader.so.
    at operator() (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:265)
    at Initialize (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:276)
    at Create (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:232)
    at operator() (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:479)

warning: [obs-browser: 'GPU Browser'] Error: This document requires 'TrustedHTML' assignment. (:1)
warning: [obs-browser: 'GPU Browser'] Error: Uncaught TypeError: Failed to set the 'innerHTML' property on 'Element': This document requires 'TrustedHTML' assignment. (:1)
Warning: GetAdapters() is deprecated. Call EnumerateAdapters(options) instead.
```
It seems that the build by @materusPL works for me from their NUR: https://github.com/kuviman/nixfiles/issues/4#issuecomment-1749698192 - so not a major priority for me right now as I can use that. However thought it worth mentioning here.

## Maintainers
@jb55 @MP2E @v @miangraham @fpletz

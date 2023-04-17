From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `obs-studio` Browser Source - Hardware Acceleration not Enabled
Date: Mon, 17 Apr 2023 02:56:43 +0000
Message-ID: <226468.c1510617218@nixpkgs.nixlore.dev>
In-Reply-To: <226468@nixpkgs.nixlore.dev>
References: <226468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226468#issuecomment-1510617218
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed on nixos 22.11+wayland. Relevant-looking log exerpts:

```console
$ obs --verbose
...
info: Command Line Arguments: --verbose
info: Platform: Wayland
...
info: Kernel Version: Linux 6.2.10
info: Distribution: NixOS "22.11"
info: Session Type: wayland
info: Qt Version: 6.4.1 (runtime), 6.4.1 (compiled)
...
info: OBS 28.1.2 (linux)
...
info: Initializing OpenGL...
info: Using EGL/Wayland
...
info: OpenGL loaded successfully, version 4.6 (Core Profile) Mesa 22.2.5, shading language 4.60
...
debug: Required module function 'obs_module_load' in module '/nix/store/5l8xglyfmqajry02gqir2z70pzxmzvs5-obs-studio-28.1.2//lib/obs-plugins/libcef.so' not found, loading of module failed
debug: Failed to load module file '/nix/store/5l8xglyfmqajry02gqir2z70pzxmzvs5-obs-studio-28.1.2//lib/obs-plugins/libcef.so', not an OBS plugin
...
debug: Loading module: obs-browser.so
info: [obs-browser]: Version 2.18.7
info: [obs-browser]: CEF Version 100.0.4896.127 (runtime), 100.0.24+g0783cf8+chromium-100.0.4896.127 (compiled)
...
Error: Couldn't load Vulkan. Searched /nix/store/5l8xglyfmqajry02gqir2z70pzxmzvs5-obs-studio-28.1.2/lib/obs-plugins/libvulkan.so.1, /nix/store/5l8xglyfmqajry02gqir2z70pzxmzvs5-obs-studio-28.1.2/lib/obs-plugins/libvulkan.so.1, /nix/store/5l8xglyfmqajry02gqir2z70pzxmzvs5-obs-studio-28.1.2/lib/obs-plugins/libvulkan.so.1, libvulkan.so.1.
    at operator() (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:198)
    at Initialize (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:203)
    at Create (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:165)
    at operator() (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:420)

Error: Couldn't load Vulkan. Searched /nix/store/5l8xglyfmqajry02gqir2z70pzxmzvs5-obs-studio-28.1.2/lib/obs-plugins/libvk_swiftshader.so, /nix/store/5l8xglyfmqajry02gqir2z70pzxmzvs5-obs-studio-28.1.2/lib/obs-plugins/libvk_swiftshader.so, /nix/store/5l8xglyfmqajry02gqir2z70pzxmzvs5-obs-studio-28.1.2/lib/obs-plugins/libvk_swiftshader.so, libvk_swiftshader.so.
    at operator() (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:198)
    at Initialize (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:209)
    at Create (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:165)
    at operator() (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:420)

warning: [obs-browser: 'Browser'] Error: This document requires 'TrustedHTML' assignment. (:1)
warning: [obs-browser: 'Browser'] Error: Uncaught TypeError: Failed to set the 'innerHTML' property on 'Element': This document requires 'TrustedHTML' assignment. (:1)
```

@JonBoyleCoding as a sanity check would you mind sharing the version of obs you see in About->Help when this succeeds under flatpak (probably 29.something)?

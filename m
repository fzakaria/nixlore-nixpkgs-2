From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan disabled in chromium: Couldn't open libvulkan.so.1
Date: Sun, 12 Dec 2021 13:09:00 +0000
Message-ID: <150398.c991895660@nixpkgs.nixlore.dev>
In-Reply-To: <150398@nixpkgs.nixlore.dev>
References: <150398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150398#issuecomment-991895660
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is actionable, AFAIK Chromium's Vulkan support is still pretty experimental (depending on the platform). Did it even ever work before? Also: X11 or Wayland, which flags are you using for Chromium, and could you provide the full output?

`Couldn't open libvulkan.so.1` might be actionable but apparently it's only a warning so idk... You could use `strace` to figure out the complete path where Chromium expects `libvulkan.so.1`. Relevant parts from the source code:
- https://source.chromium.org/chromium/chromium/src/+/main:third_party/dawn/src/dawn_native/vulkan/BackendVk.cpp;l=43;drc=15fec68a4f73051c8e25da68dc3c8eefeec72941
- https://source.chromium.org/chromium/chromium/src/+/main:third_party/dawn/src/dawn_native/vulkan/BackendVk.cpp;l=173;drc=15fec68a4f73051c8e25da68dc3c8eefeec72941;bpv=0;bpt=1

But since Dawn (https://dawn.googlesource.com/dawn) is Google's WebGPU implementation this shouldn't even be relevant (yet).

Anyway, I'm afraid you're on your own here as I don't have enough time to give it a proper look.

(Potentially) also interesting/relevant:
- https://bugs.chromium.org/p/chromium/issues/detail?id=898268
- https://bugs.archlinux.org/task/71888
- https://bugs.chromium.org/p/chromium/issues/detail?id=848385
- https://linuxreviews.org/The_State_Of_Vulkan_Rendering_In_Chromium_84:_Say_Goodbye_To_All_VRAM,_RAM_and_Swap,_Chromium_Will_Eat_It_All

PS: I also finally submitted https://github.com/NixOS/nixpkgs/pull/150417 but that should only be relevant when using SwiftShader.

From: "romatthe" <romatthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: 1.7.3331 -> 1.7.4554
Date: Mon, 01 May 2023 20:53:18 +0000
Message-ID: <219156.c1530240348@nixpkgs.nixlore.dev>
In-Reply-To: <219156@nixpkgs.nixlore.dev>
References: <219156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219156#issuecomment-1530240348
X-GitHub-Login: romatthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I took some time to test this, here's what I found. It's probably just an Nvidia/Wayland issue or a `nvidia-offload`/Wayland issue.

This is likely unrelated to how this is packaged at all, and as such is probably irrelevant, but I'm leaving the results here just in case. 

I tested this on two systems. The first one is my workstation with an RNDA2 AMD GPU. The second one is a laptop with an Intel/discrete Nvidia card combo (RTX 2060 mobile). I use the classic nvidia-offload script to run games and emulators:

```bash
export __NV_PRIME_RENDER_OFFLOAD=1
export __NV_PRIME_RENDER_OFFLOAD_PROVIDER=NVIDIA-G0
export __GLX_VENDOR_LIBRARY_NAME=nvidia
export __VK_LAYER_NV_optimus=NVIDIA_only
exec "$@"
```

Here are the results of my tests

| System |Renderer | Result |
|------------|--------------|:---------:|
| Workstation (Radeon) | Software | ✅ OK |
| Workstation (Radeon) | OpenGL | ✅ OK |
| Workstation (Radeon) | Vulkan | ✅ OK |
| Laptop (Intel UHD) | Software | ✅ OK |
| Laptop (Intel UHD) | OpenGL | ✅ OK |
| Laptop (Intel UHD) | Vulkan | ✅ OK |
| Laptop (`nvidia-offload`) | Software | ✅ OK |
| Laptop (`nvidia-offload`) | OpenGL | ✅ OK |
| Laptop (`nvidia-offload`) | Vulkan | ❌ ERROR |

❌: The error here is the Wayland protocol error I mentioned earlier. I tried debugging this issue further and get some more specifics on the exact error, but was unsuccessful. Using `QT_QPA_PLATFORM=xcb` solves the issue here.

I've heard people mention that `nvidia-offload` does not work with Wayland-native applications, but that does not quite explain why choosing the OpenGL renderer does not pose a problem.

Either way, I know this is probably not very useful, but I thought I'd mention it anyway. I will have some time in the upcoming hours to try out this build more generally, so I'll let you know about that as well.

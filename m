From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardware acceleration not working on chromium based browsers
Date: Sat, 09 Nov 2024 10:03:56 +0000
Message-ID: <249152.c2466155251@nixpkgs.nixlore.dev>
In-Reply-To: <249152@nixpkgs.nixlore.dev>
References: <249152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249152#issuecomment-2466155251
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to make Vivaldi find the Vulkan driver for my AMD iGPU by using the following:

```bash
VK_LOADER_DEBUG=driver \
VK_ADD_DRIVER_FILES=/run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json \
vivaldi --enable-features=VaapiVideoDecoder,VaapiIgnoreDriverChecks,Vulkan,DefaultANGLEVulkan,VulkanFromANGLE
```

Here's the status information from the `vivaldi:gpu` page:

![Screenshot From 2024-11-09 12-06-37](https://github.com/user-attachments/assets/51e0c3cf-361b-4d3d-a2ff-e39e077f980d)

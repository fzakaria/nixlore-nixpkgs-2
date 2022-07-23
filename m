From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {waifu2x,realcugan}-ncnn-vulkan: init at 20220419 and 20220318
Date: Sat, 23 Jul 2022 13:37:15 +0000
Message-ID: <182551.c1193127021@nixpkgs.nixlore.dev>
In-Reply-To: <182551@nixpkgs.nixlore.dev>
References: <182551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182551#issuecomment-1193127021
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new derivations lgtm. I tried running `waifu2x-ncnn-vulkan` on Darwin, but it crashes when using the GPU. I can run it on the CPU, but that is really slow.

I tried it with MoltenVK from nixpkgs, upstream’s 1.1.10 release, and upstream HEAD. All crash in the same place. However, I just upgraded to macOS 12.5 on my primary computer, so I tried on one of our other Macs still on 12.4. It worked. 😬

This could be an Apple Silicon GPU versus Radeon 580 thing. I don’t know. I’m going to report this to upstream MoltenVK in case 12.5 broke something. I’ve included the backtrace below for reference.

```
* thread #1, queue = 'com.apple.main-thread', stop reason = EXC_BAD_ACCESS (code=1, address=0x10)
  * frame #0: 0x00000002010f0a68 AGXMetalG13X`___lldb_unnamed_symbol3655$$AGXMetalG13X + 804
    frame #1: 0x0000000200ff3c4c AGXMetalG13X`___lldb_unnamed_symbol2806$$AGXMetalG13X + 108
    frame #2: 0x0000000200ff3bd4 AGXMetalG13X`___lldb_unnamed_symbol2805$$AGXMetalG13X + 92
    frame #3: 0x0000000103a92fe8 libMoltenVK.dylib`MVKImagePlane::updateMTLTextureContent(MVKImageSubresource&, unsigned long long, unsigned long long) + 704
    frame #4: 0x0000000103a93d1c libMoltenVK.dylib`MVKImageMemoryBinding::bindDeviceMemory(MVKDeviceMemory*, unsigned long long) + 820
    frame #5: 0x0000000103a69300 libMoltenVK.dylib`vkBindImageMemory + 248
    frame #6: 0x0000000100f83fb8 libncnn.1.0.80.01.01.dylib`ncnn::VkBlobAllocator::fastMalloc(int, int, int, unsigned long, int) + 680
    frame #7: 0x0000000100fdb7e4 libncnn.1.0.80.01.01.dylib`ncnn::VkImageMat::create(int, unsigned long, ncnn::VkAllocator*) + 228
    frame #8: 0x0000000100f9a324 libncnn.1.0.80.01.01.dylib`ncnn::VulkanDevicePrivate::create_dummy_buffer_image() + 176
    frame #9: 0x0000000100f9c8c8 libncnn.1.0.80.01.01.dylib`ncnn::VulkanDevice::VulkanDevice(int) + 6820
    frame #10: 0x0000000100f9f114 libncnn.1.0.80.01.01.dylib`ncnn::get_gpu_device(int) + 144
    frame #11: 0x0000000100015414 waifu2x-ncnn-vulkan`main + 9088
    frame #12: 0x000000010005508c dyld`start + 520
```

Edit: I can’t reproduce with upstream’s macOS distribution, but it statically links MoltenVK. I’m going to build with Xcode and see if I can reproduce before reporting upstream.

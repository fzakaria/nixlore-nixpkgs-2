From: "RusticCraftsman" <RusticCraftsman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UE5 (Unreal Engine 5 Game Engine)
Date: Tue, 08 Aug 2023 12:49:06 +0000
Message-ID: <124963.c1669549417@nixpkgs.nixlore.dev>
In-Reply-To: <124963@nixpkgs.nixlore.dev>
References: <124963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124963#issuecomment-1669549417
X-GitHub-Login: RusticCraftsman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Downloading the binary from https://www.unrealengine.com/en-US/linux, and just running `DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1 steam-run ./Engine/Binaries/Linux/UnrealEditor` everything seemed to work out of the box, including c++ projects and vscode! ![Screenshot from 2022-07-20 14-23-04](https://user-images.githubusercontent.com/20145996/180086108-3d9f4fe6-92da-4980-8f59-fb30973ac420.png)
> > 
> > 
> > Not in my case, in my case it crashes, im trying to use 5.2, the error is the following
> > ```
> > [2023.06.11-21.22.31:155][  0]LogCore: Error: appError called: Fatal error: [File:./Runtime/VulkanRHI/Private/VulkanUtil.cpp] [Line: 1017] 
> > VulkanRHI::vkCreateQueryPool(Device->GetInstanceHandle(), &PoolCreateInfo, VULKAN_CPU_ALLOCATOR, &QueryPool) failed, VkResult=-2
> >  at ./Runtime/VulkanRHI/Private/VulkanQuery.cpp:52 
> >  with error VK_ERROR_OUT_OF_DEVICE_MEMORY
> > 0x00007f23893396e9 libUnrealEditor-VulkanRHI.so!VulkanRHI::VerifyVulkanResult(VkResult, char const*, char const*, unsigned int) [/mnt/horde/++UE5/Sync/Engine/Source/./Runtime/VulkanRHI/Private/VulkanUtil.cpp:1016]
> > 0x00007f23892e25b3 libUnrealEditor-VulkanRHI.so!FVulkanQueryPool::FVulkanQueryPool(FVulkanDevice*, FVulkanCommandBufferManager*, unsigned int, VkQueryType, bool) [/mnt/horde/++UE5/Sync/Engine/Source/./Runtime/VulkanRHI/Private/VulkanQuery.cpp:52]
> > 0x00007f23892ed95c libUnrealEditor-VulkanRHI.so!FVulkanRayTracingCompactionRequestHandler::FVulkanRayTracingCompactionRequestHandler(FVulkanDevice*) [/mnt/horde/++UE5/Sync/Engine/Source/./Runtime/VulkanRHI/Private/VulkanRayTracing.cpp:1165]
> > 0x00007f2389260891 libUnrealEditor-VulkanRHI.so!FVulkanDevice::InitGPU() [/mnt/horde/++UE5/Sync/Engine/Source/./Runtime/VulkanRHI/Private/VulkanDevice.cpp:1266]
> > 0x00007f23892fb290 libUnrealEditor-VulkanRHI.so!FVulkanDynamicRHI::InitInstance() [/mnt/horde/++UE5/Sync/Engine/Source/./Runtime/VulkanRHI/Private/VulkanRHI.cpp:751]
> > 0x00007f23892faf5d libUnrealEditor-VulkanRHI.so!FVulkanDynamicRHI::Init() [/mnt/horde/++UE5/Sync/Engine/Source/./Runtime/VulkanRHI/Private/VulkanRHI.cpp:256]
> > 0x00007f244612c26e libUnrealEditor-RHI.so!RHIInit(bool) [/mnt/horde/++UE5/Sync/Engine/Source/./Runtime/RHI/Private/DynamicRHI.cpp:347]
> > 0x0000000000253481 UnrealEditor!FEngineLoop::PreInitPreStartupScreen(char16_t const*) [/mnt/horde/++UE5/Sync/Engine/Source/./Runtime/Launch/Private/LaunchEngineLoop.cpp:3207]
> > 0x0000000000249f62 UnrealEditor!GuardedMain(char16_t const*) [/mnt/horde/++UE5/Sync/Engine/Source/./Runtime/Launch/Private/Launch.cpp:140]
> > 0x00007f24420c79ba libUnrealEditor-UnixCommonStartup.so!CommonUnixMain(int, char**, int (*)(char16_t const*), void (*)()) [/mnt/horde/++UE5/Sync/Engine/Source/Runtime/Unix/UnixCommonStartup/Private/UnixCommonStartup.cpp:269]
> > 0x00007f2441dfc24e libc.so.6!UnknownFunction(0x2924d)
> > 0x00007f2441dfc309 libc.so.6!__libc_start_main(+0x88)
> > 0x0000000000236749 UnrealEditor!_start()
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > My system is good enough to run unreal engine, so i dont think is my hardware
> 
> may not be valid, my dedicated GPU was not working at that time without knowing it, so the error could have been caused by that, no clue

Working using new nvidia official method nvidia-offload instead of now deprecated bumblebee on x11, running the following command:

` DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1 nvidia-offload steam-run ./Engine/Binaries/Linux/UnrealEditor `

nvidia-offload in my case is just a script located in path that set the following env variables:
```
__NV_PRIME_RENDER_OFFLOAD=1
__NV_PRIME_RENDER_OFFLOAD_PROVIDER=NVIDIA-G0
__GLX_VENDOR_LIBRARY_NAME=nvidia
__VK_LAYER_NV_optimus=NVIDIA_only
```

my laptop has a 1060 MOBILE and an i7-8750H with 16 gigs, so if you got a similar setup, this should work.

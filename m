From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: 2020.Q3.1 -> 2020.Q3.2
Date: Thu, 23 Jul 2020 16:06:41 +0000
Message-ID: <93698.c663093692@nixpkgs.nixlore.dev>
In-Reply-To: <93698@nixpkgs.nixlore.dev>
References: <93698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93698#issuecomment-663093692
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch. I created a debug build. Output:
```
AMD-PAL: Warn: Unconditional Alert | Reason: Failed to get function pointer for: amdgpu_cs_create_sem (/build/amdvlk-src/drivers/pal/inc/util/palLibrary.h:84:GetFunction)
AMD-PAL: Warn: Unconditional Alert | Reason: Failed to get function pointer for: amdgpu_cs_signal_sem (/build/amdvlk-src/drivers/pal/inc/util/palLibrary.h:84:GetFunction)
AMD-PAL: Warn: Unconditional Alert | Reason: Failed to get function pointer for: amdgpu_cs_wait_sem (/build/amdvlk-src/drivers/pal/inc/util/palLibrary.h:84:GetFunction)
AMD-PAL: Warn: Unconditional Alert | Reason: Failed to get function pointer for: amdgpu_cs_export_sem (/build/amdvlk-src/drivers/pal/inc/util/palLibrary.h:84:GetFunction)
AMD-PAL: Warn: Unconditional Alert | Reason: Failed to get function pointer for: amdgpu_cs_import_sem (/build/amdvlk-src/drivers/pal/inc/util/palLibrary.h:84:GetFunction)
AMD-PAL: Warn: Unconditional Alert | Reason: Failed to get function pointer for: amdgpu_cs_destroy_sem (/build/amdvlk-src/drivers/pal/inc/util/palLibrary.h:84:GetFunction)
AMD-PAL: Warn: Unconditional Alert | Reason: Failed to get function pointer for: amdgpu_create_bo_from_phys_mem (/build/amdvlk-src/drivers/pal/inc/util/palLibrary.h:84:GetFunction)
AMD-PAL: Warn: Unconditional Alert | Reason: Failed to get function pointer for: amdgpu_bo_remap_secure (/build/amdvlk-src/drivers/pal/inc/util/palLibrary.h:84:GetFunction)
AMD-PAL: Warn: Unconditional Alert | Reason: Failed to get function pointer for: amdgpu_query_private_aperture (/build/amdvlk-src/drivers/pal/inc/util/palLibrary.h:84:GetFunction)
AMD-PAL: Warn: Unconditional Alert | Reason: Failed to get function pointer for: amdgpu_query_shared_aperture (/build/amdvlk-src/drivers/pal/inc/util/palLibrary.h:84:GetFunction)
AMD-PAL: Warn: Unconditional Alert | Reason: Failed to get function pointer for: amdgpu_bo_get_phys_address (/build/amdvlk-src/drivers/pal/inc/util/palLibrary.h:84:GetFunction)
AMD-PAL: Warn: Unconditional Alert | Reason: Failed to get function pointer for: amdgpu_cs_reserved_vmid (/build/amdvlk-src/drivers/pal/inc/util/palLibrary.h:84:GetFunction)
AMD-PAL: Warn: Unconditional Alert | Reason: Failed to get function pointer for: amdgpu_cs_unreserved_vmid (/build/amdvlk-src/drivers/pal/inc/util/palLibrary.h:84:GetFunction)
AMD-PAL: Warn: Unconditional Alert | Reason: Failed to get function pointer for: amdgpu_cs_syncobj_query2 (/build/amdvlk-src/drivers/pal/inc/util/palLibrary.h:84:GetFunction)
AMD-PAL: Warn: Unconditional Alert | Reason: Failed to get function pointer for: amdgpu_cs_ctx_create3 (/build/amdvlk-src/drivers/pal/inc/util/palLibrary.h:84:GetFunction)
AMD-PAL: Warn: Unconditional Alert | Reason: Unknown (/build/amdvlk-src/drivers/pal/src/core/os/amdgpu/amdgpuDevice.cpp:656:EarlyInit)
AMD-PAL: Warn: Unconditional Alert | Reason: Unknown (/build/amdvlk-src/drivers/pal/src/core/os/amdgpu/amdgpuDevice.cpp:656:EarlyInit)
AMD-PAL: Warn: Alert triggered: IsErrorResult(result) | Reason: Unknown (/build/amdvlk-src/drivers/pal/src/util/lnx/lnxOpenssl.cpp:57:OpenLibrary)
AMD-PAL: Warn: Alert triggered: IsErrorResult(result) | Reason: Unknown (/build/amdvlk-src/drivers/pal/src/util/platformKey.cpp:45:GetPlatformKeySize)
AMD-PAL: Error: Assertion failed: IsPowerOfTwo(alignment) | Reason: Unknown (/build/amdvlk-src/drivers/pal/inc/util/palInlineFuncs.h:469:Pow2Align)
zsh: trace trap (core dumped)  /nix/store/l267swbvlwnz8zz3jw8138iivahk4fqd-vulkan-tools-1.2.131.1/bin/vkcube
```
Backtrace:
```
(gdb) bt full
#0  __GI_raise (sig=sig@entry=5) at ../sysdeps/unix/sysv/linux/raise.c:50
        set = {__val = {0, 6651767366868306944, 0, 0, 472446402651, 140737323736517, 140737324062056, 
            140737323744904, 140737488307152, 140737281317254, 57, 140737323747671, 140737488305672, 
            140737488305672, 16, 140737488305672}}
        pid = <optimized out>
        tid = <optimized out>
        ret = <optimized out>
#1  0x00007ffff384ab68 in Util::Pow2Align<unsigned long> (value=40, alignment=0)
    at /build/amdvlk-src/drivers/pal/inc/util/palInlineFuncs.h:435
        __func__ = "Pow2Align"
#2  0x00007ffff3a8733f in Util::GetPlatformKeySize (algorithm=algorithm@entry=Util::HashAlgorithm::Sha1)
    at /build/amdvlk-src/drivers/pal/src/util/platformKey.cpp:51
        i = 0
        info = {contextObjectSize = 0, contextObjectAlignment = 0, outputBufferSize = 0}
        result = <optimized out>
        __func__ = "GetPlatformKeySize"
        size = <optimized out>
#3  0x00007ffff38ae357 in vk::PhysicalDevice::InitializePlatformKey (this=this@entry=0x6be9a8, settings=...)
    at /build/amdvlk-src/drivers/xgl/icd/api/vk_physical_device.cpp:546
        memSize = <optimized out>
        pMem = <optimized out>
        initialData = {properties = {apiVersion = 4202642, driverVersion = 8388760, vendorID = 4098, 
            deviceID = 26591, deviceType = VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU, 
            deviceName = "Radeon RX 580 Series", '\000' <repeats 235 times>, 
            pipelineCacheUUID = "\032\371\255^\350+\270\372b.\317|LşQ", limits = {maxImageDimension1D = 0, 
              maxImageDimension2D = 0, maxImageDimension3D = 0, maxImageDimensionCube = 0, 
              maxImageArrayLayers = 0, maxTexelBufferElements = 0, maxUniformBufferRange = 0, 
              maxStorageBufferRange = 0, maxPushConstantsSize = 0, maxMemoryAllocationCount = 0, 
              maxSamplerAllocationCount = 0, bufferImageGranularity = 0, sparseAddressSpaceSize = 0, 
              maxBoundDescriptorSets = 0, maxPerStageDescriptorSamplers = 0, 
              maxPerStageDescriptorUniformBuffers = 0, maxPerStageDescriptorStorageBuffers = 0, 
              maxPerStageDescriptorSampledImages = 0, maxPerStageDescriptorStorageImages = 0, 
              maxPerStageDescriptorInputAttachments = 0, maxPerStageResources = 0, 
              maxDescriptorSetSamplers = 0, maxDescriptorSetUniformBuffers = 0, 
--Type <RET> for more, q to quit, c to continue without paging--
              maxDescriptorSetUniformBuffersDynamic = 0, maxDescriptorSetStorageBuffers = 0, 
              maxDescriptorSetStorageBuffersDynamic = 0, maxDescriptorSetSampledImages = 0, 
              maxDescriptorSetStorageImages = 0, maxDescriptorSetInputAttachments = 0, 
              maxVertexInputAttributes = 0, maxVertexInputBindings = 0, maxVertexInputAttributeOffset = 0, 
              maxVertexInputBindingStride = 0, maxVertexOutputComponents = 0, 
              maxTessellationGenerationLevel = 0, maxTessellationPatchSize = 0, 
              maxTessellationControlPerVertexInputComponents = 0, 
              maxTessellationControlPerVertexOutputComponents = 0, 
              maxTessellationControlPerPatchOutputComponents = 0, 
              maxTessellationControlTotalOutputComponents = 0, 
              maxTessellationEvaluationInputComponents = 0, maxTessellationEvaluationOutputComponents = 0, 
              maxGeometryShaderInvocations = 0, maxGeometryInputComponents = 0, 
              maxGeometryOutputComponents = 0, maxGeometryOutputVertices = 0, 
              maxGeometryTotalOutputComponents = 0, maxFragmentInputComponents = 0, 
              maxFragmentOutputAttachments = 0, maxFragmentDualSrcAttachments = 0, 
              maxFragmentCombinedOutputResources = 0, maxComputeSharedMemorySize = 0, 
              maxComputeWorkGroupCount = {0, 0, 0}, maxComputeWorkGroupInvocations = 0, 
              maxComputeWorkGroupSize = {0, 0, 0}, subPixelPrecisionBits = 0, subTexelPrecisionBits = 0, 
              mipmapPrecisionBits = 0, maxDrawIndexedIndexValue = 0, maxDrawIndirectCount = 0, 
              maxSamplerLodBias = 0, maxSamplerAnisotropy = 0, maxViewports = 0, maxViewportDimensions = {
                0, 0}, viewportBoundsRange = {0, 0}, viewportSubPixelBits = 0, minMemoryMapAlignment = 0, 
              minTexelBufferOffsetAlignment = 0, minUniformBufferOffsetAlignment = 0, 
              minStorageBufferOffsetAlignment = 0, minTexelOffset = 0, maxTexelOffset = 0, 
              minTexelGatherOffset = 0, maxTexelGatherOffset = 0, minInterpolationOffset = 0, 
              maxInterpolationOffset = 0, subPixelInterpolationOffsetBits = 0, maxFramebufferWidth = 0, 
              maxFramebufferHeight = 0, maxFramebufferLayers = 0, framebufferColorSampleCounts = 0, 
              framebufferDepthSampleCounts = 0, framebufferStencilSampleCounts = 0, 
              framebufferNoAttachmentsSampleCounts = 0, maxColorAttachments = 0, 
              sampledImageColorSampleCounts = 0, sampledImageIntegerSampleCounts = 0, 
              sampledImageDepthSampleCounts = 0, sampledImageStencilSampleCounts = 0, 
              storageImageSampleCounts = 0, maxSampleMaskWords = 0, timestampComputeAndGraphics = 0, 
              timestampPeriod = 0, maxClipDistances = 0, maxCullDistances = 0, 
              maxCombinedClipAndCullDistances = 0, discreteQueuePriorities = 0, pointSizeRange = {0, 0}, 
              lineWidthRange = {0, 0}, pointSizeGranularity = 0, lineWidthGranularity = 0, strictLines = 0, 
--Type <RET> for more, q to quit, c to continue without paging--
              standardSampleLocations = 0, optimalBufferCopyOffsetAlignment = 0, 
              optimalBufferCopyRowPitchAlignment = 0, nonCoherentAtomSize = 0}, sparseProperties = {
              residencyStandard2DBlockShape = 1, residencyStandard2DMultisampleBlockShape = 0, 
              residencyStandard3DBlockShape = 0, residencyAlignedMipSize = 0, 
              residencyNonResidentStrict = 1}}, timestamp = {0x0 <repeats 25 times>}}
        result = <optimized out>
```
Didn't have time to dig deeper yet.

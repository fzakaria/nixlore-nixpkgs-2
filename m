From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: 2020.Q3.1 -> 2020.Q3.2
Date: Thu, 23 Jul 2020 16:58:53 +0000
Message-ID: <93698.c663119766@nixpkgs.nixlore.dev>
In-Reply-To: <93698@nixpkgs.nixlore.dev>
References: <93698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93698#issuecomment-663119766
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I add OpenSSL to the library path, these assertions errors are gone:

```
AMD-PAL: Warn: Alert triggered: IsErrorResult(result) | Reason: Unknown (/build/amdvlk-src/drivers/pal/src/util/lnx/lnxOpenssl.cpp:57:OpenLibrary)
AMD-PAL: Warn: Alert triggered: IsErrorResult(result) | Reason: Unknown (/build/amdvlk-src/drivers/pal/src/util/platformKey.cpp:45:GetPlatformKeySize)
AMD-PAL: Error: Assertion failed: IsPowerOfTwo(alignment) | Reason: Unknown (/build/amdvlk-src/drivers/pal/inc/util/palInlineFuncs.h:469:Pow2Align)
```

Now raises an exception in `VerifyExtensions`:

```
1  0x00007ffff38ade7d in vk::VerifyExtensions (dev=...)
    at /build/amdvlk-src/drivers/xgl/icd/api/vk_physical_device.cpp:6242
        apiVersion = 4202642
        __func__ = "VerifyExtensions"
#2  0x00007ffff38adf0d in vk::VerifyProperties (device=...)
    at /build/amdvlk-src/drivers/xgl/icd/api/vk_physical_device.cpp:6284
        limits = {maxImageDimension1D = 16384, maxImageDimension2D = 16384, maxImageDimension3D = 2048, 
          maxImageDimensionCube = 16384, maxImageArrayLayers = 2048, maxTexelBufferElements = 4294967295, 
          maxUniformBufferRange = 4294967295, maxStorageBufferRange = 4294967295, maxPushConstantsSize = 128, 
          maxMemoryAllocationCount = 4294967295, maxSamplerAllocationCount = 1048576, bufferImageGranularity = 1, 
          sparseAddressSpaceSize = 106300440576, maxBoundDescriptorSets = 32, 
          maxPerStageDescriptorSamplers = 4294967295, maxPerStageDescriptorUniformBuffers = 4294967295, 
          maxPerStageDescriptorStorageBuffers = 4294967295, maxPerStageDescriptorSampledImages = 4294967295, 
          maxPerStageDescriptorStorageImages = 4294967295, maxPerStageDescriptorInputAttachments = 4294967295, 
          maxPerStageResources = 4294967295, maxDescriptorSetSamplers = 4294967295, 
          maxDescriptorSetUniformBuffers = 4294967295, maxDescriptorSetUniformBuffersDynamic = 8, 
          maxDescriptorSetStorageBuffers = 4294967295, maxDescriptorSetStorageBuffersDynamic = 8, 
          maxDescriptorSetSampledImages = 4294967295, maxDescriptorSetStorageImages = 4294967295, 
          maxDescriptorSetInputAttachments = 4294967295, maxVertexInputAttributes = 64, maxVertexInputBindings = 32, 
          maxVertexInputAttributeOffset = 4294967295, maxVertexInputBindingStride = 16383, 
          maxVertexOutputComponents = 128, maxTessellationGenerationLevel = 64, maxTessellationPatchSize = 32, 
          maxTessellationControlPerVertexInputComponents = 128, maxTessellationControlPerVertexOutputComponents = 128, 
          maxTessellationControlPerPatchOutputComponents = 120, maxTessellationControlTotalOutputComponents = 4096, 
          maxTessellationEvaluationInputComponents = 128, maxTessellationEvaluationOutputComponents = 128, 
          maxGeometryShaderInvocations = 127, maxGeometryInputComponents = 128, maxGeometryOutputComponents = 128, 
          maxGeometryOutputVertices = 1024, maxGeometryTotalOutputComponents = 16384, maxFragmentInputComponents = 128, 
          maxFragmentOutputAttachments = 8, maxFragmentDualSrcAttachments = 1, 
          maxFragmentCombinedOutputResources = 4294967295, maxComputeSharedMemorySize = 65536, 
          maxComputeWorkGroupCount = {65535, 65535, 65535}, maxComputeWorkGroupInvocations = 1024, 
          maxComputeWorkGroupSize = {1024, 1024, 1024}, subPixelPrecisionBits = 8, subTexelPrecisionBits = 8,
```

From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 2.93.5 -> 3.0.0, keep old as blender_2_93, refactor, support wayland
Date: Thu, 03 Feb 2022 13:47:50 +0000
Message-ID: <148550.c1029008161@nixpkgs.nixlore.dev>
In-Reply-To: <148550@nixpkgs.nixlore.dev>
References: <148550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148550#issuecomment-1029008161
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kanashimia 

> blender 3.0 requires OptiX 7.3 or later

This is not the case. I tried to compile with 7.4 but get the following errors. Using 7.3 works fine. It needs to be exactly 7.3, even according to the docs here https://wiki.blender.org/wiki/Building_Blender/CUDA

```
blender> /build/blender-3.0.0/intern/cycles/device/optix/device_impl.cpp: In member function 'virtual bool ccl::OptiXDevice::load_kernels(ccl::uint)':
blender> /build/blender-3.0.0/intern/cycles/device/optix/device_impl.cpp:211:33: error: 'OPTIX_COMPILE_DEBUG_LEVEL_LINEINFO' was not declared in this scope; did you mean 'OPTIX_COMPILE_DEBUG_LEVEL_MINIMAL'?
blender>   211 |     module_options.debugLevel = OPTIX_COMPILE_DEBUG_LEVEL_LINEINFO;
blender>       |                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
blender>       |                                 OPTIX_COMPILE_DEBUG_LEVEL_MINIMAL
blender> /build/blender-3.0.0/intern/cycles/device/optix/device_impl.cpp:414:31: error: 'OPTIX_COMPILE_DEBUG_LEVEL_LINEINFO' was not declared in this scope; did you mean 'OPTIX_COMPILE_DEBUG_LEVEL_MINIMAL'?
blender>   414 |     link_options.debugLevel = OPTIX_COMPILE_DEBUG_LEVEL_LINEINFO;
blender>       |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
blender>       |                               OPTIX_COMPILE_DEBUG_LEVEL_MINIMAL
blender> [ 71%] Building CXX object source/blender/compositor/CMakeFiles/bf_compositor.dir/nodes/COM_DisplaceNode.cc.o
blender> [ 71%] Building C object source/blender/makesrna/intern/CMakeFiles/makesrna.dir/rna_material_api.c.o
blender> /build/blender-3.0.0/intern/cycles/device/optix/device_impl.cpp: In member function 'virtual void ccl::OptiXDevice::build_bvh(ccl::BVH*, ccl::Progress&, bool)':
blender> /build/blender-3.0.0/intern/cycles/device/optix/device_impl.cpp:1498:27: error: 'OPTIX_INSTANCE_FLAG_DISABLE_TRANSFORM' was not declared in this scope; did you mean 'OPTIX_INSTANCE_FLAG_DISABLE_ANYHIT'?
blender>  1498 |         instance.flags |= OPTIX_INSTANCE_FLAG_DISABLE_TRANSFORM;
blender>       |                           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
blender>       |                           OPTIX_INSTANCE_FLAG_DISABLE_ANYHIT
blender> [ 71%] Building CXX object source/blender/compositor/CMakeFiles/bf_compositor.dir/nodes/COM_MapUVNode.cc.o
blender> [ 71%] Building C object source/blender/makesrna/intern/CMakeFiles/makesrna.dir/rna_mesh_api.c.o
blender> /build/blender-3.0.0/intern/cycles/device/optix/device_impl.cpp:1515:29: error: 'OPTIX_INSTANCE_FLAG_DISABLE_TRANSFORM' was not declared in this scope; did you mean 'OPTIX_INSTANCE_FLAG_DISABLE_ANYHIT'?
blender>  1515 |           instance.flags |= OPTIX_INSTANCE_FLAG_DISABLE_TRANSFORM;
```

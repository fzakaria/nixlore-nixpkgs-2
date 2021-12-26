From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: init at 17.4.3
Date: Sun, 26 Dec 2021 23:01:31 +0000
Message-ID: <152113.c1001252334@nixpkgs.nixlore.dev>
In-Reply-To: <152113@nixpkgs.nixlore.dev>
References: <152113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152113#issuecomment-1001252334
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Summarizing replies from #94032:

## Working correctly on (at least @jshcmpbll's) Nvidia GPU system

@jshcmpbll - [Original Comment](https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-1001075963)

> https://user-images.githubusercontent.com/16374374/147394189-36d42d5d-a2f3-477e-84bc-dd052a9cf670.png
>
> Seems to be working as expected for me. Nvidia GPU. Had to transcode my h264 videos to DNxHD -
>
> ```shell
> ffmpeg -y -i A001_004_20211217.MOV -f mov -vcodec dnxhd -vf "scale=1920:1080,fps=30" -profile:v dnxhr_hq 004_dnxhd.MOV
> ```
>
> I cant speak for performance as I'm remotely accessing my nix machine but it seems pretty good. Also, using gausian blur effect to hide the video content so.. I can confirm thats working as well 😄
>
> Hats off you two and the amazing work! @tfmoraes @davidak
>
> Edit: another note, I was seeing online that AAC isnt supported for Linux so that might be why you weren't getting audio. Might need to transcode it.
>
> > Also, the Linux port does not support AAC audio. You will need to separate that out into an independent AIFF or WAVE file in order to use it in Resolve.
> > https://forum.blackmagicdesign.com/viewtopic.php?f=21&t=78058

## Lack of h.264 support is expected on Linux, does not block

@peti - [Original Comment](https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-1001149055)

> I found out what's going on. According to https://beginnersapproach.com/davinci-resolve-frequently-asked-questions/#DaVinci-Resolve-Use-MP4, the free version of Resolve supports H.264, like I thought, but only on MacOS and Windows! The Linux version does not support h.264, indeed.

## AMDGPU support is broken due to [ROCm issues with DaVinci Resolve](https://github.com/RadeonOpenCompute/ROCm/issues/1345)

@InternetUnexplorer - [Original Comment](https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-1001090558)

> Using Resolve with an AMD GPU on Linux is… complicated at the moment. ROCm currently [does not work](https://github.com/RadeonOpenCompute/ROCm/issues/1345) with it and has not for a while; one needs to use the AMDGPU-PRO driver for OpenCL, which (last I checked) isn't in Nixpkgs. Fortunately the recent release [seems to have made packaging it easier](https://www.reddit.com/r/Amd/comments/rkrbyl/amd_updates_amdgpupro_driver_for_linux_with_a_new/) if someone wants to do that in the future, but I don't think it's worth holding up this PR for.
>
> FWIW, I did try to run the PR myself (I have an RX 6800). The program did not start unfortunately.
>
> (very incomplete) NixOS configuration (nixos-unstable)
>
> ```nix
> { config, lib, pkgs, ... }: {
>   boot.kernelPackages = pkgs.linuxPkgs_zen;
>   boot.initrd.kernelModules = [ "amdgpu" ];
> 
>   services.xserver.enable = true;
>   services.xserver.desktopManager.plasma5.enable = true;
> 
>   hardware.opengl = {
>     enable = true;
>     setLdLibraryPath = true;
>     driSupport32Bit = true;
>   };
> 
>   hardware.opengl.extraPackages = with pkgs; [
>     rocm-opencl-icd
>     rocm-opencl-runtime
>   ];
> 
>   # ...
> }
> ```
>
>
>
> Output of clinfo
>
> ```
> Number of platforms                               1
>   Platform Name                                   AMD Accelerated Parallel Processing
>   Platform Vendor                                 Advanced Micro Devices, Inc.
>   Platform Version                                OpenCL 2.0 AMD-APP (3305.0)
>   Platform Profile                                FULL_PROFILE
>   Platform Extensions                             cl_khr_icd cl_amd_event_callback 
>   Platform Extensions function suffix             AMD
> 
>   Platform Name                                   AMD Accelerated Parallel Processing
> Number of devices                                 1
>   Device Name                                     gfx1030
>   Device Vendor                                   Advanced Micro Devices, Inc.
>   Device Vendor ID                                0x1002
>   Device Version                                  OpenCL 2.0 
>   Driver Version                                  3305.0 (HSA1.1,LC)
>   Device OpenCL C Version                         OpenCL C 2.0 
>   Device Type                                     GPU
>   Device Board Name (AMD)                         Device 73bf
>   Device PCI-e ID (AMD)                           0x73bf
>   Device Topology (AMD)                           PCI-E, 0000:0b:00.0
>   Device Profile                                  FULL_PROFILE
>   Device Available                                Yes
>   Compiler Available                              Yes
>   Linker Available                                Yes
>   Max compute units                               30
>   SIMD per compute unit (AMD)                     4
>   SIMD width (AMD)                                32
>   SIMD instruction width (AMD)                    1
>   Max clock frequency                             2475MHz
>   Graphics IP (AMD)                               10.3
>   Device Partition                                (core)
>     Max number of sub-devices                     30
>     Supported partition types                     None
>     Supported affinity domains                    (n/a)
>   Max work item dimensions                        3
>   Max work item sizes                             1024x1024x1024
>   Max work group size                             256
>   Preferred work group size (AMD)                 256
>   Max work group size (AMD)                       1024
>   Preferred work group size multiple (kernel)     32
>   Wavefront width (AMD)                           32
>   Preferred / native vector sizes                 
>     char                                                 4 / 4       
>     short                                                2 / 2       
>     int                                                  1 / 1       
>     long                                                 1 / 1       
>     half                                                 1 / 1        (cl_khr_fp16)
>     float                                                1 / 1       
>     double                                               1 / 1        (cl_khr_fp64)
>   Half-precision Floating-point support           (cl_khr_fp16)
>     Denormals                                     No
>     Infinity and NANs                             No
>     Round to nearest                              No
>     Round to zero                                 No
>     Round to infinity                             No
>     IEEE754-2008 fused multiply-add               No
>     Support is emulated in software               No
>   Single-precision Floating-point support         (core)
>     Denormals                                     Yes
>     Infinity and NANs                             Yes
>     Round to nearest                              Yes
>     Round to zero                                 Yes
>     Round to infinity                             Yes
>     IEEE754-2008 fused multiply-add               Yes
>     Support is emulated in software               No
>     Correctly-rounded divide and sqrt operations  Yes
>   Double-precision Floating-point support         (cl_khr_fp64)
>     Denormals                                     Yes
>     Infinity and NANs                             Yes
>     Round to nearest                              Yes
>     Round to zero                                 Yes
>     Round to infinity                             Yes
>     IEEE754-2008 fused multiply-add               Yes
>     Support is emulated in software               No
>   Address bits                                    64, Little-Endian
>   Global memory size                              17163091968 (15.98GiB)
>   Global free memory (AMD)                        16760832 (15.98GiB) 16760832 (15.98GiB)
>   Global memory channels (AMD)                    8
>   Global memory banks per channel (AMD)           4
>   Global memory bank width (AMD)                  256 bytes
>   Error Correction support                        No
>   Max memory allocation                           14588628168 (13.59GiB)
>   Unified memory for Host and Device              No
>   Shared Virtual Memory (SVM) capabilities        (core)
>     Coarse-grained buffer sharing                 Yes
>     Fine-grained buffer sharing                   Yes
>     Fine-grained system sharing                   No
>     Atomics                                       No
>   Minimum alignment for any data type             128 bytes
>   Alignment of base address                       1024 bits (128 bytes)
>   Preferred alignment for atomics                 
>     SVM                                           0 bytes
>     Global                                        0 bytes
>     Local                                         0 bytes
>   Max size for global variable                    14588628168 (13.59GiB)
>   Preferred total size of global vars             17163091968 (15.98GiB)
>   Global Memory cache type                        Read/Write
>   Global Memory cache size                        16384 (16KiB)
>   Global Memory cache line size                   64 bytes
>   Image support                                   Yes
>     Max number of samplers per kernel             29631
>     Max size for 1D images from buffer            134217728 pixels
>     Max 1D or 2D image array size                 8192 images
>     Base address alignment for 2D image buffers   256 bytes
>     Pitch alignment for 2D image buffers          256 pixels
>     Max 2D image size                             16384x16384 pixels
>     Max 3D image size                             16384x16384x8192 pixels
>     Max number of read image args                 128
>     Max number of write image args                8
>     Max number of read/write image args           64
>   Max number of pipe args                         16
>   Max active pipe reservations                    16
>   Max pipe packet size                            1703726280 (1.587GiB)
>   Local memory type                               Local
>   Local memory size                               65536 (64KiB)
>   Local memory size per CU (AMD)                  65536 (64KiB)
>   Local memory banks (AMD)                        32
>   Max number of constant args                     8
>   Max constant buffer size                        14588628168 (13.59GiB)
>   Preferred constant buffer size (AMD)            16384 (16KiB)
>   Max size of kernel argument                     1024
>   Queue properties (on host)                      
>     Out-of-order execution                        No
>     Profiling                                     Yes
>   Queue properties (on device)                    
>     Out-of-order execution                        Yes
>     Profiling                                     Yes
>     Preferred size                                262144 (256KiB)
>     Max size                                      8388608 (8MiB)
>   Max queues on device                            1
>   Max events on device                            1024
>   Prefer user sync for interop                    Yes
>   Number of P2P devices (AMD)                     0
>   Profiling timer resolution                      1ns
>   Profiling timer offset since Epoch (AMD)        0ns (Wed Dec 31 16:00:00 1969)
>   Execution capabilities                          
>     Run OpenCL kernels                            Yes
>     Run native kernels                            No
>     Thread trace supported (AMD)                  No
>     Number of async queues (AMD)                  8
>     Max real-time compute queues (AMD)            8
>     Max real-time compute units (AMD)             30
>   printf() buffer size                            4194304 (4MiB)
>   Built-in kernels                                (n/a)
>   Device Extensions                               cl_khr_fp64 cl_khr_global_int32_base_atomics cl_khr_global_int32_extended_atomics cl_khr_local_int32_base_atomics cl_khr_local_int32_extended_atomics cl_khr_int64_base_atomics cl_khr_int64_extended_atomics cl_khr_3d_image_writes cl_khr_byte_addressable_store cl_khr_fp16 cl_amd_device_attribute_query cl_amd_media_ops cl_amd_media_ops2 cl_khr_image2d_from_buffer cl_khr_subgroups cl_khr_depth_images cl_amd_copy_buffer_p2p cl_amd_assembly_program 
> 
> NULL platform behavior
>   clGetPlatformInfo(NULL, CL_PLATFORM_NAME, ...)  No platform
>   clGetDeviceIDs(NULL, CL_DEVICE_TYPE_ALL, ...)   No platform
>   clCreateContext(NULL, ...) [default]            No platform
>   clCreateContext(NULL, ...) [other]              Success [AMD]
>   clCreateContextFromType(NULL, CL_DEVICE_TYPE_DEFAULT)  Success (1)
>     Platform Name                                 AMD Accelerated Parallel Processing
>     Device Name                                   gfx1030
>   clCreateContextFromType(NULL, CL_DEVICE_TYPE_CPU)  No devices found in platform
>   clCreateContextFromType(NULL, CL_DEVICE_TYPE_GPU)  Success (1)
>     Platform Name                                 AMD Accelerated Parallel Processing
>     Device Name                                   gfx1030
>   clCreateContextFromType(NULL, CL_DEVICE_TYPE_ACCELERATOR)  No devices found in platform
>   clCreateContextFromType(NULL, CL_DEVICE_TYPE_CUSTOM)  No devices found in platform
>   clCreateContextFromType(NULL, CL_DEVICE_TYPE_ALL)  Success (1)
>     Platform Name                                 AMD Accelerated Parallel Processing
>     Device Name                                   gfx1030
> ```
>
>
>
> ResolveDebug.txt
>
> ```
> 0x7fc6e47816c0 | Main                 | INFO  | 2021-12-25 16:47:57,075 | Running DaVinci Resolve v17.4.1.0004 (Linux/Clang x86_64)
> 0x7fc6e47816c0 | Main                 | INFO  | 2021-12-25 16:47:57,075 | BMD_BUILD_UUID 254c9474-fc7e-4bd1-8cc2-2eda11ec6601
> 0x7fc6e47816c0 | Main                 | INFO  | 2021-12-25 16:47:57,075 | BMD_GIT_COMMIT 89abac8875e8bcbb2c29a852b2599b31b4ec544f
> 0x7fc6e47816c0 | GPUDetect            | INFO  | 2021-12-25 16:47:57,075 | Starting GPUDetect 1.2-a3
> 0x7fc6e47816c0 | GPUDetect            | INFO  | 2021-12-25 16:47:57,182 | Done in 106 ms.
> 0x7fc6e47816c0 | GPUDetect            | INFO  | 2021-12-25 16:47:57,182 | Detected System:
> 0x7fc6e47816c0 | GPUDetect            | INFO  | 2021-12-25 16:47:57,182 |   - OS: Linux NixOS 22.05 (Quokka)
> 0x7fc6e47816c0 | GPUDetect            | INFO  | 2021-12-25 16:47:57,182 |   - Model: ASUSTeK ROG STRIX X470-I GAMING
> 0x7fc6e47816c0 | GPUDetect            | INFO  | 2021-12-25 16:47:57,182 |   - System ID: 54af30b5cd5d4360bc085ca6bcffc99a
> 0x7fc6e47816c0 | GPUDetect            | INFO  | 2021-12-25 16:47:57,182 |   - CPU: AMD Ryzen 7 2700X Eight-Core, 16 threads, x86-64
> 0x7fc6e47816c0 | GPUDetect            | INFO  | 2021-12-25 16:47:57,182 |   - RAM: 7.3 GiB used of 62.8 GiB
> 0x7fc6e47816c0 | GPUDetect            | INFO  | 2021-12-25 16:47:57,182 | Detected 1 GPUs:
> 0x7fc6e47816c0 | GPUDetect            | INFO  | 2021-12-25 16:47:57,182 |   - "AMD Device 73bf" (gpu:79134433.44ad5459) <- Main Display GPU
> 0x7fc6e47816c0 | GPUDetect            | INFO  | 2021-12-25 16:47:57,182 |     Discrete, 383 MiB used of 16.0 GiB VRAM, PCI:11:0.0
> 0x7fc6e47816c0 | GPUDetect            | INFO  | 2021-12-25 16:47:57,182 |     Matches: OpenCL, XOrg
> 0x7fc6e47816c0 | GPUDetect            | INFO  | 2021-12-25 16:47:57,182 | Detected 1 monitors:
> 0x7fc6e47816c0 | Main.GPUConfig       | INFO  | 2021-12-25 16:47:57,182 | Compute API set to automatic, defaulting to OpenCL.
> 0x7fc6e47816c0 | Main.GPUConfig       | INFO  | 2021-12-25 16:47:57,182 | Selected compute API: OpenCL
> 0x7fc6e47816c0 | Main.GPUConfig       | INFO  | 2021-12-25 16:47:57,182 | Automatic GPU Selection:
> 0x7fc6e47816c0 | Main.GPUConfig       | INFO  | 2021-12-25 16:47:57,182 |   - "AMD Device 73bf" (gpu:79134433.44ad5459)
> 0x7fc6e47816c0 | IO                   | INFO  | 2021-12-25 16:47:57,182 | RED InitializeSdk with library path at /nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/libs
> 0x7fc6e47816c0 | IO                   | INFO  | 2021-12-25 16:47:57,210 | R3DAPI 8.0.4-52A07 (20210708 Lx64S) R3DSDK 8.0.4-52A07 (20210708 Lx64D C3B1) RED OPENCL 8.0.4-50959 (20210708) [/nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/libs/] init is successful
> 0x7fc6e47816c0 | Main                 | INFO  | 2021-12-25 16:47:57,210 | 0 RED rocket cards available
> libDeckLinkAPI.so: cannot open shared object file: No such file or directory
> 0x7fc6e47816c0 | Main                 | INFO  | 2021-12-25 16:47:57,210 | Decklink model name: '', version: ''
> 0x7fc6e47816c0 | DVIP                 | INFO  | 2021-12-25 16:47:57,210 | DVIP release/17.4.1 build 6 (18220cf89913c0157b01513791bf5b2454d6aa75). Release, version 17.4.1.
> 0x7fc5beffd640 | IO                   | INFO  | 2021-12-25 16:47:57,211 | Using DNxHR library v2.7.0.10r
> 0x7fc5bf7fe640 | Fusion               | INFO  | 2021-12-25 16:47:57,379 | Fusion Build: 6ed4fd1d_0007 (Oct 28 2021 15:53:36)
> 0x7fc5beffd640 | IO                   | INFO  | 2021-12-25 16:47:57,382 | IO codec library load completed in 171 ms.
> 0x7fc5a6577640 | Fusion               | INFO  | 2021-12-25 16:47:57,382 | fusionsystem: = "/nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/libs/Fusion/libfusionsystem.so"
> 0x7fc5a6577640 | Fusion               | INFO  | 2021-12-25 16:47:57,385 | FusionLibs: = "/nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/libs/Fusion/"
> 0x7fc5a6577640 | Fusion               | INFO  | 2021-12-25 16:47:57,386 | UserData:   = "/home/alex/.local/share/DaVinciResolve/Fusion"
> 0x7fc5a6577640 | Fusion               | INFO  | 2021-12-25 16:47:57,386 | Profiles:   = "UserData:Profiles/"
> Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.
> 
> 
> ==========[CRASH DUMP]==========
> #TIME Sat Dec 25 16:47:57 2021 - Uptime 00:00:00 (hh:mm:ss)
> #PROGRAM_NAME DaVinci Resolve v17.4.1.0004 (Linux/Clang x86_64)
> #BMD_ARCHITECTURE x86_64
> #BMD_BUILD_UUID 254c9474-fc7e-4bd1-8cc2-2eda11ec6601
> #BMD_GIT_COMMIT 89abac8875e8bcbb2c29a852b2599b31b4ec544f
> #BMD_UTIL_VERSION 17.4.1.0004
> #OS Linux
> 
> /nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/bin/resolve() [0x410aea9]
> /nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/bin/resolve() [0x410a30b]
> /usr/lib/libpthread.so.0(+0x12ef0) [0x7fc70c890ef0]
> /usr/lib/libc.so.6(gsignal+0xca) [0x7fc6f0d60baa]
> /usr/lib/libc.so.6(abort+0xff) [0x7fc6f0d4b523]
> /nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/libs/libQt5Core.so.5(+0xa80d6) [0x7fc6f30d30d6]
> /nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/libs/libQt5Core.so.5(_ZNK14QMessageLogger5fatalEPKcz+0xbd) [0x7fc6f30d45e1]
> /nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/libs/libQt5DBus.so.5(+0x6425e) [0x7fc700e9125e]
> /nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/libs/libQt5DBus.so.5(_ZN15QDBusConnection14localMachineIdEv+0x1f) [0x7fc700e4381f]
> /nix/store/mrv5kzyvdkb7nl9ccdm8jr91r5qfhrmp-qtbase-5.15.3-bin/lib/qt-5.15.3/plugins/platforminputcontexts/libibusplatforminputcontextplugin.so(+0xb2a2) [0x7fc6c757c2a2]
> /nix/store/mrv5kzyvdkb7nl9ccdm8jr91r5qfhrmp-qtbase-5.15.3-bin/lib/qt-5.15.3/plugins/platforminputcontexts/libibusplatforminputcontextplugin.so(+0xef4a) [0x7fc6c757ff4a]
> /nix/store/mrv5kzyvdkb7nl9ccdm8jr91r5qfhrmp-qtbase-5.15.3-bin/lib/qt-5.15.3/plugins/platforminputcontexts/libibusplatforminputcontextplugin.so(+0xf78e) [0x7fc6c758078e]
> /nix/store/mrv5kzyvdkb7nl9ccdm8jr91r5qfhrmp-qtbase-5.15.3-bin/lib/qt-5.15.3/plugins/platforminputcontexts/libibusplatforminputcontextplugin.so(+0xf9e4) [0x7fc6c75809e4]
> /nix/store/mrv5kzyvdkb7nl9ccdm8jr91r5qfhrmp-qtbase-5.15.3-bin/lib/qt-5.15.3/plugins/platforminputcontexts/libibusplatforminputcontextplugin.so(+0x1505a) [0x7fc6c758605a]
> /nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/libs/libQt5Gui.so.5(_ZN28QPlatformInputContextFactory6createERK7QString+0x166) [0x7fc6f3a79516]
> /nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/libs/libQt5XcbQpa.so.5(_ZN15QXcbIntegration10initializeEv+0x39) [0x7fc5ad3d61c9]
> /nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/libs/libQt5Gui.so.5(_ZN22QGuiApplicationPrivate20eventDispatcherReadyEv+0x24) [0x7fc6f3a8a794]
> /nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/libs/libQt5Core.so.5(_ZN23QCoreApplicationPrivate4initEv+0x6bd) [0x7fc6f32bea6d]
> /nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/libs/libQt5Gui.so.5(_ZN22QGuiApplicationPrivate4initEv+0x19) [0x7fc6f3a84359]
> /nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/libs/libQt5Widgets.so.5(_ZN19QApplicationPrivate4initEv+0x9) [0x7fc6f28306b9]
> /nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/bin/resolve() [0x21818b8]
> /nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/bin/resolve() [0x2144cd8]
> /nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/bin/resolve() [0x214184f]
> /usr/lib/libc.so.6(__libc_start_main+0xd0) [0x7fc6f0d4c780]
> /nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/bin/resolve() [0x2140d3b]
> Signal Number = 6
> 
> ================================
> 0x7fc6e47816c0 | CrashReport          | ERROR | 2021-12-25 16:47:57,757 | Compress() : Failed to add file:/home/alex/.local/share/DaVinciResolve/configs/UI.preset to archive.
> 0x7fc6e47816c0 | CrashReport          | ERROR | 2021-12-25 16:47:57,757 | Compress() : Failed to add file:/home/alex/.local/share/DaVinciResolve/configs/config.user.xml to archive.
> ActCCMessage Already in Table: Code= c005, Mode= 13, Level=  1, CmdKey= -1, Option= 0
> ActCCMessage Already in Table: Code= c006, Mode= 13, Level=  1, CmdKey= -1, Option= 0
> ActCCMessage Already in Table: Code= c007, Mode= 13, Level=  1, CmdKey= -1, Option= 0
> ActCCMessage Already in Table: Code= 2282, Mode=  0, Level=  0, CmdKey= 8, Option= 0
> PnlMsgActionStringAdapter Already in Table: Code= 615e, Mode=  0, Level=  0, CmdKey= -1, Option= 0
> ```
>
>
> I would be happy to continue testing stuff though, please let me know if there's anything else you'd like me to try.
>
> P.S. @s-ol, Resolve is highly demanding and so I'd be _really_ surprised if you manage to get it working with integrated graphics, but don't let me discourage you from trying if you want to give it a go! (I could be wrong after all!)

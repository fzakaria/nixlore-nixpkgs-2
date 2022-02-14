From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: init at 17.4.3
Date: Mon, 14 Feb 2022 01:22:19 +0000
Message-ID: <152113.c1038526645@nixpkgs.nixlore.dev>
In-Reply-To: <152113@nixpkgs.nixlore.dev>
References: <152113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152113#issuecomment-1038526645
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The aforementioned [amdgpu-pro update](https://github.com/NixOS/nixpkgs/pull/151019) is now merged (in unstable). Would anyone be willing to test whether it fixes Resolve w/ AMD cards?

~~Unfortunately it still doesn't work for me with my RX 6800 (I don't even get a splash screen). It's entirely possible that something is just broken with my setup or I'm doing something dumb, but unfortunately I don't have too much time to debug it right now. I made sure to clear `~/.local/share/DaVinciResolve` before starting it but it didn't seem to help. IMO it might be worth merging this for now though so the NVIDIA peeps can use it, and we can always work on getting AMD cards working later.~~

**Edit:** nevermind, I still had ROCm in my `hardware.opengl.extraPackages`; when removed I don't get any output from `clinfo` at all :(. I thought I just had to set `xserver.videoDrivers = [ "amdgpu-pro" ]` but I'm clearly missing something. I can't seem to figure out though…

clinfo
```
Number of platforms                               1
  Platform Name                                   AMD Accelerated Parallel Processing
  Platform Vendor                                 Advanced Micro Devices, Inc.
  Platform Version                                OpenCL 2.2 AMD-APP (3361.0)
  Platform Profile                                FULL_PROFILE
  Platform Extensions                             cl_khr_icd cl_amd_event_callback 
  Platform Extensions function suffix             AMD
  Platform Host timer resolution                  1ns

  Platform Name                                   AMD Accelerated Parallel Processing
Number of devices                                 1
  Device Name                                     gfx1030
  Device Vendor                                   Advanced Micro Devices, Inc.
  Device Vendor ID                                0x1002
  Device Version                                  OpenCL 2.0 
  Driver Version                                  3361.0 (HSA1.1,LC)
  Device OpenCL C Version                         OpenCL C 2.0 
  Device Type                                     GPU
  Device Board Name (AMD)                         AMD Radeon RX 6800
  Device PCI-e ID (AMD)                           0x73bf
  Device Topology (AMD)                           PCI-E, 0000:0b:00.0
  Device Profile                                  FULL_PROFILE
  Device Available                                Yes
  Compiler Available                              Yes
  Linker Available                                Yes
  Max compute units                               30
  SIMD per compute unit (AMD)                     4
  SIMD width (AMD)                                32
  SIMD instruction width (AMD)                    1
  Max clock frequency                             2475MHz
  Graphics IP (AMD)                               10.3
  Device Partition                                (core)
    Max number of sub-devices                     30
    Supported partition types                     None
    Supported affinity domains                    (n/a)
  Max work item dimensions                        3
  Max work item sizes                             1024x1024x1024
  Max work group size                             256
  Preferred work group size (AMD)                 256
  Max work group size (AMD)                       1024
  Preferred work group size multiple (kernel)     32
  Wavefront width (AMD)                           32
  Preferred / native vector sizes                 
    char                                                 4 / 4       
    short                                                2 / 2       
    int                                                  1 / 1       
    long                                                 1 / 1       
    half                                                 1 / 1        (cl_khr_fp16)
    float                                                1 / 1       
    double                                               1 / 1        (cl_khr_fp64)
  Half-precision Floating-point support           (cl_khr_fp16)
    Denormals                                     No
    Infinity and NANs                             No
    Round to nearest                              No
    Round to zero                                 No
    Round to infinity                             No
    IEEE754-2008 fused multiply-add               No
    Support is emulated in software               No
  Single-precision Floating-point support         (core)
    Denormals                                     Yes
    Infinity and NANs                             Yes
    Round to nearest                              Yes
    Round to zero                                 Yes
    Round to infinity                             Yes
    IEEE754-2008 fused multiply-add               Yes
    Support is emulated in software               No
    Correctly-rounded divide and sqrt operations  Yes
  Double-precision Floating-point support         (cl_khr_fp64)
    Denormals                                     Yes
    Infinity and NANs                             Yes
    Round to nearest                              Yes
    Round to zero                                 Yes
    Round to infinity                             Yes
    IEEE754-2008 fused multiply-add               Yes
    Support is emulated in software               No
  Address bits                                    64, Little-Endian
  Global memory size                              17163091968 (15.98GiB)
  Global free memory (AMD)                        16760832 (15.98GiB) 16760832 (15.98GiB)
  Global memory channels (AMD)                    8
  Global memory banks per channel (AMD)           4
  Global memory bank width (AMD)                  256 bytes
  Error Correction support                        No
  Max memory allocation                           14588628168 (13.59GiB)
  Unified memory for Host and Device              No
  Shared Virtual Memory (SVM) capabilities        (core)
    Coarse-grained buffer sharing                 Yes
    Fine-grained buffer sharing                   Yes
    Fine-grained system sharing                   No
    Atomics                                       No
  Minimum alignment for any data type             128 bytes
  Alignment of base address                       1024 bits (128 bytes)
  Preferred alignment for atomics                 
    SVM                                           0 bytes
    Global                                        0 bytes
    Local                                         0 bytes
  Max size for global variable                    14588628168 (13.59GiB)
  Preferred total size of global vars             17163091968 (15.98GiB)
  Global Memory cache type                        Read/Write
  Global Memory cache size                        16384 (16KiB)
  Global Memory cache line size                   64 bytes
  Image support                                   Yes
    Max number of samplers per kernel             29631
    Max size for 1D images from buffer            134217728 pixels
    Max 1D or 2D image array size                 8192 images
    Base address alignment for 2D image buffers   256 bytes
    Pitch alignment for 2D image buffers          256 pixels
    Max 2D image size                             16384x16384 pixels
    Max 3D image size                             16384x16384x8192 pixels
    Max number of read image args                 128
    Max number of write image args                8
    Max number of read/write image args           64
  Max number of pipe args                         16
  Max active pipe reservations                    16
  Max pipe packet size                            1703726280 (1.587GiB)
  Local memory type                               Local
  Local memory size                               65536 (64KiB)
  Local memory size per CU (AMD)                  65536 (64KiB)
  Local memory banks (AMD)                        32
  Max number of constant args                     8
  Max constant buffer size                        14588628168 (13.59GiB)
  Preferred constant buffer size (AMD)            16384 (16KiB)
  Max size of kernel argument                     1024
  Queue properties (on host)                      
    Out-of-order execution                        No
    Profiling                                     Yes
  Queue properties (on device)                    
    Out-of-order execution                        Yes
    Profiling                                     Yes
    Preferred size                                262144 (256KiB)
    Max size                                      8388608 (8MiB)
  Max queues on device                            1
  Max events on device                            1024
  Prefer user sync for interop                    Yes
  Number of P2P devices (AMD)                     0
  Profiling timer resolution                      1ns
  Profiling timer offset since Epoch (AMD)        0ns (Wed Dec 31 16:00:00 1969)
  Execution capabilities                          
    Run OpenCL kernels                            Yes
    Run native kernels                            No
    Thread trace supported (AMD)                  No
    Number of async queues (AMD)                  8
    Max real-time compute queues (AMD)            8
    Max real-time compute units (AMD)             30
  printf() buffer size                            4194304 (4MiB)
  Built-in kernels                                (n/a)
  Device Extensions                               cl_khr_fp64 cl_khr_global_int32_base_atomics cl_khr_global_int32_extended_atomics cl_khr_local_int32_base_atomics cl_khr_local_int32_extended_atomics cl_khr_int64_base_atomics cl_khr_int64_extended_atomics cl_khr_3d_image_writes cl_khr_byte_addressable_store cl_khr_fp16 cl_khr_gl_sharing cl_amd_device_attribute_query cl_amd_media_ops cl_amd_media_ops2 cl_khr_image2d_from_buffer cl_khr_subgroups cl_khr_depth_images cl_amd_copy_buffer_p2p cl_amd_assembly_program 

NULL platform behavior
  clGetPlatformInfo(NULL, CL_PLATFORM_NAME, ...)  No platform
  clGetDeviceIDs(NULL, CL_DEVICE_TYPE_ALL, ...)   No platform
  clCreateContext(NULL, ...) [default]            No platform
  clCreateContext(NULL, ...) [other]              Success [AMD]
  clCreateContextFromType(NULL, CL_DEVICE_TYPE_DEFAULT)  Success (1)
    Platform Name                                 AMD Accelerated Parallel Processing
    Device Name                                   gfx1030
  clCreateContextFromType(NULL, CL_DEVICE_TYPE_CPU)  No devices found in platform
  clCreateContextFromType(NULL, CL_DEVICE_TYPE_GPU)  Success (1)
    Platform Name                                 AMD Accelerated Parallel Processing
    Device Name                                   gfx1030
  clCreateContextFromType(NULL, CL_DEVICE_TYPE_ACCELERATOR)  No devices found in platform
  clCreateContextFromType(NULL, CL_DEVICE_TYPE_CUSTOM)  No devices found in platform
  clCreateContextFromType(NULL, CL_DEVICE_TYPE_ALL)  Success (1)
    Platform Name                                 AMD Accelerated Parallel Processing
    Device Name                                   gfx1030
```
ResolveDebug.txt
```
0x7f7b768326c0 | Main                 | INFO  | 2022-02-13 17:19:08,414 | Running DaVinci Resolve v17.4.3.0010 (Linux/Clang x86_64)
0x7f7b768326c0 | Main                 | INFO  | 2022-02-13 17:19:08,414 | BMD_BUILD_UUID 044313c9-9d86-4243-85e3-22551214502c
0x7f7b768326c0 | Main                 | INFO  | 2022-02-13 17:19:08,414 | BMD_GIT_COMMIT 8d3b6611302940a18771c32043157e6fc072e38e
0x7f7b768326c0 | GPUDetect            | INFO  | 2022-02-13 17:19:08,414 | Starting GPUDetect 1.2-a3
0x7f7b768326c0 | GPUDetect            | ERROR | 2022-02-13 17:19:08,525 | X11 logs not found.
0x7f7b768326c0 | GPUDetect            | ERROR | 2022-02-13 17:19:08,525 | No Main Display GPU found and no monitors found to match, defaulting to gpu:ce86be36.ece6bd40.
0x7f7b768326c0 | GPUDetect            | INFO  | 2022-02-13 17:19:08,525 | Done in 111 ms.
0x7f7b768326c0 | GPUDetect            | INFO  | 2022-02-13 17:19:08,525 | Detected System:
0x7f7b768326c0 | GPUDetect            | INFO  | 2022-02-13 17:19:08,525 |   - OS: Linux NixOS 22.05 (Quokka)
0x7f7b768326c0 | GPUDetect            | INFO  | 2022-02-13 17:19:08,525 |   - Model: ASUSTeK ROG STRIX X470-I GAMING
0x7f7b768326c0 | GPUDetect            | INFO  | 2022-02-13 17:19:08,525 |   - System ID: 54af30b5cd5d4360bc085ca6bcffc99a
0x7f7b768326c0 | GPUDetect            | INFO  | 2022-02-13 17:19:08,525 |   - CPU: AMD Ryzen 7 2700X Eight-Core, 16 threads, x86-64
0x7f7b768326c0 | GPUDetect            | INFO  | 2022-02-13 17:19:08,525 |   - RAM: 6.6 GiB used of 62.8 GiB
0x7f7b768326c0 | GPUDetect            | INFO  | 2022-02-13 17:19:08,525 | Detected 1 GPUs:
0x7f7b768326c0 | GPUDetect            | INFO  | 2022-02-13 17:19:08,526 |   - "AMD Radeon RX 6800" (gpu:ce86be36.ece6bd40) <- Main Display GPU
0x7f7b768326c0 | GPUDetect            | INFO  | 2022-02-13 17:19:08,526 |     Discrete, 383 MiB used of 16.0 GiB VRAM, PCI:11:0
0x7f7b768326c0 | GPUDetect            | INFO  | 2022-02-13 17:19:08,526 |     Matches: OpenCL
0x7f7b768326c0 | GPUDetect            | INFO  | 2022-02-13 17:19:08,526 | Detected 1 monitors:
0x7f7b768326c0 | Main.GPUConfig       | INFO  | 2022-02-13 17:19:08,526 | Compute API set to automatic, defaulting to OpenCL.
0x7f7b768326c0 | Main.GPUConfig       | INFO  | 2022-02-13 17:19:08,526 | Selected compute API: OpenCL
0x7f7b768326c0 | Main.GPUConfig       | INFO  | 2022-02-13 17:19:08,526 | Automatic GPU Selection:
0x7f7b768326c0 | Main.GPUConfig       | INFO  | 2022-02-13 17:19:08,526 |   - "AMD Radeon RX 6800" (gpu:ce86be36.ece6bd40)
0x7f7b768326c0 | IO                   | INFO  | 2022-02-13 17:19:08,526 | RED InitializeSdk with library path at /nix/store/0k6jw2avcqciysxr7ndn5im2dwjpccb0-davinci-resolve-17.4.3/libs
0x7f7b768326c0 | IO                   | INFO  | 2022-02-13 17:19:08,555 | R3DAPI 8.1.1-51614 (20211118 Lx64S) R3DSDK 8.1.1-51614 (20211118 Lx64D C3B1) RED OPENCL 8.1.1-51623 (20211117) [/nix/store/0k6jw2avcqciysxr7ndn5im2dwjpccb0-davinci-resolve-17.4.3/libs/] init is successful
0x7f7b768326c0 | Main                 | INFO  | 2022-02-13 17:19:08,556 | 0 RED rocket cards available
libDeckLinkAPI.so: cannot open shared object file: No such file or directory
0x7f7b768326c0 | Main                 | INFO  | 2022-02-13 17:19:08,556 | Decklink model name: '', version: ''
0x7f7b768326c0 | DVIP                 | INFO  | 2022-02-13 17:19:08,556 | DVIP release/17.4.3 build 11 (50cbb5789c6d49324c2ee9289ebc11d9c39b9a11). Release, version 17.4.3.
0x7f7b50d9f640 | IO                   | INFO  | 2022-02-13 17:19:08,556 | Using DNxHR library v2.7.0.10r
0x7f7b515a0640 | Fusion               | INFO  | 2022-02-13 17:19:08,749 | Fusion Build: 837b248d_0014 (Dec 21 2021 09:58:57)
0x7f7b40f1b640 | Fusion               | INFO  | 2022-02-13 17:19:08,751 | fusionsystem: = "/nix/store/0k6jw2avcqciysxr7ndn5im2dwjpccb0-davinci-resolve-17.4.3/libs/Fusion/libfusionsystem.so"
0x7f7b50d9f640 | IO                   | INFO  | 2022-02-13 17:19:08,751 | IO codec library load completed in 195 ms.
0x7f7b40f1b640 | Fusion               | INFO  | 2022-02-13 17:19:08,754 | FusionLibs: = "/nix/store/0k6jw2avcqciysxr7ndn5im2dwjpccb0-davinci-resolve-17.4.3/libs/Fusion/"
0x7f7b40f1b640 | Fusion               | INFO  | 2022-02-13 17:19:08,754 | UserData:   = "/home/alex/.local/share/DaVinciResolve/Fusion"
0x7f7b40f1b640 | Fusion               | INFO  | 2022-02-13 17:19:08,754 | Profiles:   = "UserData:Profiles/"
Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.


==========[CRASH DUMP]==========
#TIME Sun Feb 13 17:19:08 2022 - Uptime 00:00:00 (hh:mm:ss)
#PROGRAM_NAME DaVinci Resolve v17.4.3.0010 (Linux/Clang x86_64)
#BMD_ARCHITECTURE x86_64
#BMD_BUILD_UUID 044313c9-9d86-4243-85e3-22551214502c
#BMD_GIT_COMMIT 8d3b6611302940a18771c32043157e6fc072e38e
#BMD_UTIL_VERSION 17.4.3.0010
#OS Linux

/nix/store/0k6jw2avcqciysxr7ndn5im2dwjpccb0-davinci-resolve-17.4.3/bin/resolve() [0x410f5e9]
/nix/store/0k6jw2avcqciysxr7ndn5im2dwjpccb0-davinci-resolve-17.4.3/bin/resolve() [0x410ea2b]
/usr/lib/libpthread.so.0(+0x12ef0) [0x7f7b9ed30ef0]
/usr/lib/libc.so.6(gsignal+0xca) [0x7f7b82f22baa]
/usr/lib/libc.so.6(abort+0xff) [0x7f7b82f0d523]
/nix/store/0k6jw2avcqciysxr7ndn5im2dwjpccb0-davinci-resolve-17.4.3/libs/libQt5Core.so.5(+0xa80d6) [0x7f7b852950d6]
/nix/store/0k6jw2avcqciysxr7ndn5im2dwjpccb0-davinci-resolve-17.4.3/libs/libQt5Core.so.5(_ZNK14QMessageLogger5fatalEPKcz+0xbd) [0x7f7b852965e1]
/nix/store/0k6jw2avcqciysxr7ndn5im2dwjpccb0-davinci-resolve-17.4.3/libs/libQt5DBus.so.5(+0x6425e) [0x7f7b9307925e]
/nix/store/0k6jw2avcqciysxr7ndn5im2dwjpccb0-davinci-resolve-17.4.3/libs/libQt5DBus.so.5(_ZN15QDBusConnection14localMachineIdEv+0x1f) [0x7f7b9302b81f]
/nix/store/wvwnszmxrrn01yvjx3ghmcng8krbh111-qtbase-5.15.3-bin/lib/qt-5.15.3/plugins/platforminputcontexts/libibusplatforminputcontextplugin.so(+0xb2a2) [0x7f7b595142a2]
/nix/store/wvwnszmxrrn01yvjx3ghmcng8krbh111-qtbase-5.15.3-bin/lib/qt-5.15.3/plugins/platforminputcontexts/libibusplatforminputcontextplugin.so(+0xef4a) [0x7f7b59517f4a]
/nix/store/wvwnszmxrrn01yvjx3ghmcng8krbh111-qtbase-5.15.3-bin/lib/qt-5.15.3/plugins/platforminputcontexts/libibusplatforminputcontextplugin.so(+0xf78e) [0x7f7b5951878e]
/nix/store/wvwnszmxrrn01yvjx3ghmcng8krbh111-qtbase-5.15.3-bin/lib/qt-5.15.3/plugins/platforminputcontexts/libibusplatforminputcontextplugin.so(+0xf9e4) [0x7f7b595189e4]
/nix/store/wvwnszmxrrn01yvjx3ghmcng8krbh111-qtbase-5.15.3-bin/lib/qt-5.15.3/plugins/platforminputcontexts/libibusplatforminputcontextplugin.so(+0x1505a) [0x7f7b5951e05a]
/nix/store/0k6jw2avcqciysxr7ndn5im2dwjpccb0-davinci-resolve-17.4.3/libs/libQt5Gui.so.5(_ZN28QPlatformInputContextFactory6createERK7QString+0x166) [0x7f7b85c3b516]
/nix/store/0k6jw2avcqciysxr7ndn5im2dwjpccb0-davinci-resolve-17.4.3/libs/libQt5XcbQpa.so.5(_ZN15QXcbIntegration10initializeEv+0x39) [0x7f7b43cff1c9]
/nix/store/0k6jw2avcqciysxr7ndn5im2dwjpccb0-davinci-resolve-17.4.3/libs/libQt5Gui.so.5(_ZN22QGuiApplicationPrivate20eventDispatcherReadyEv+0x24) [0x7f7b85c4c794]
/nix/store/0k6jw2avcqciysxr7ndn5im2dwjpccb0-davinci-resolve-17.4.3/libs/libQt5Core.so.5(_ZN23QCoreApplicationPrivate4initEv+0x6bd) [0x7f7b85480a6d]
/nix/store/0k6jw2avcqciysxr7ndn5im2dwjpccb0-davinci-resolve-17.4.3/libs/libQt5Gui.so.5(_ZN22QGuiApplicationPrivate4initEv+0x19) [0x7f7b85c46359]
/nix/store/0k6jw2avcqciysxr7ndn5im2dwjpccb0-davinci-resolve-17.4.3/libs/libQt5Widgets.so.5(_ZN19QApplicationPrivate4initEv+0x9) [0x7f7b849f26b9]
/nix/store/0k6jw2avcqciysxr7ndn5im2dwjpccb0-davinci-resolve-17.4.3/bin/resolve() [0x21855b8]
/nix/store/0k6jw2avcqciysxr7ndn5im2dwjpccb0-davinci-resolve-17.4.3/bin/resolve() [0x2148806]
/nix/store/0k6jw2avcqciysxr7ndn5im2dwjpccb0-davinci-resolve-17.4.3/bin/resolve() [0x214532f]
/usr/lib/libc.so.6(__libc_start_main+0xd0) [0x7f7b82f0e780]
/nix/store/0k6jw2avcqciysxr7ndn5im2dwjpccb0-davinci-resolve-17.4.3/bin/resolve() [0x214481b]
Signal Number = 6

================================
0x7f7b768326c0 | CrashReport          | ERROR | 2022-02-13 17:19:09,182 | Compress() : Failed to add file:/home/alex/.local/share/DaVinciResolve/configs/UI.preset to archive.
0x7f7b768326c0 | CrashReport          | ERROR | 2022-02-13 17:19:09,183 | Compress() : Failed to add file:/home/alex/.local/share/DaVinciResolve/configs/config.user.xml to archive.
ActCCMessage Already in Table: Code= c005, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= c006, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= c007, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= 2282, Mode=  0, Level=  0, CmdKey= 8, Option= 0
PnlMsgActionStringAdapter Already in Table: Code= 615e, Mode=  0, Level=  0, CmdKey= -1, Option= 0
```

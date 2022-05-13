From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-open: init at 515.43.04
Date: Fri, 13 May 2022 16:51:37 +0000
Message-ID: <172660.c1126255527@nixpkgs.nixlore.dev>
In-Reply-To: <172660@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660#issuecomment-1126255527
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are probably the relevant bits:

x logs
```
xserver-wrapper[1646]: (II) NVIDIA: The X server supports PRIME Render Offload.
xserver-wrapper[1646]: (EE) NVIDIA(GPU-0): Failed to initialize the NVIDIA GPU at PCI:1:0:0.  Please
xserver-wrapper[1646]: (EE) NVIDIA(GPU-0):     check your system's kernel log for additional error
xserver-wrapper[1646]: (EE) NVIDIA(GPU-0):     messages and refer to Chapter 8: Common Problems in the
xserver-wrapper[1646]: (EE) NVIDIA(GPU-0):     README for additional information.
xserver-wrapper[1646]: (EE) NVIDIA(GPU-0): Failed to initialize the NVIDIA graphics device!
xserver-wrapper[1646]: (EE) NVIDIA(0): Failing initialization of X screen
xserver-wrapper[1646]: (II) UnloadModule: "nvidia"
xserver-wrapper[1646]: (II) UnloadSubModule: "glxserver_nvidia"
xserver-wrapper[1646]: (II) Unloading glxserver_nvidia
xserver-wrapper[1646]: (II) UnloadSubModule: "wfb"
```

kernel logs
```
kernel: nvidia: loading out-of-tree module taints kernel.
kernel: nvidia-nvlink: Nvlink Core is being initialized, major device number 247
kernel: NVRM cpuidInfoAMD: Unrecognized AMD processor in cpuidInfoAMD
kernel: nvidia 0000:01:00.0: enabling device (0000 -> 0003)
kernel: nvidia 0000:01:00.0: vgaarb: changed VGA decodes: olddecodes=io+mem,decodes=none:owns=none
kernel: NVRM: loading NVIDIA UNIX Open Kernel Module for x86_64  515.43.04  Release Build  (nixbld@)  Thu May 12 20:56:12 UTC 2022
kernel: nvidia-modeset: Loading NVIDIA UNIX Open Kernel Mode Setting Driver for x86_64  515.43.04  Release Build  (nixbld@)  Thu May 12 20:55:37 UTC 2022
kernel: [drm] [nvidia-drm] [GPU ID 0x00000100] Loading driver
kernel: NVRM nvAssertOkFailedNoLog: Assertion failed: Generic operating system error [NV_ERR_OPERATING_SYSTEM] (0x00000059) returned from ((rpc_message_header_v *)pKernelGsp->pRpc->message_buffer)->rpc_result @ kernel_gsp.c:2061
kernel: NVRM nvAssertOkFailedNoLog: Assertion failed: Generic operating system error [NV_ERR_OPERATING_SYSTEM] (0x00000059) returned from kgspWaitForRmInitDone(pGpu, pKernelGsp) @ kernel_gsp_ga102.c:210
kernel: NVRM nvAssertFailedNoLog: Assertion failed: status == NV_OK @ kernel_gsp_ga102.c:216
kernel: NVRM kgspInitRm_IMPL: cannot bootstrap riscv/gsp: 0x59
kernel: NVRM RmInitAdapter: Cannot initialize GSP firmware RM
kernel: NVRM: GPU 0000:01:00.0: RmInitAdapter failed! (0x63:0x59:1689)
kernel: NVRM: GPU 0000:01:00.0: rm_init_adapter failed, device minor number 0
kernel: [drm:nv_drm_load [nvidia_drm]] *ERROR* [nvidia-drm] [GPU ID 0x00000100] Failed to allocate NvKmsKapiDevice
kernel: [drm:nv_drm_probe_devices [nvidia_drm]] *ERROR* [nvidia-drm] [GPU ID 0x00000100] Failed to register device
```

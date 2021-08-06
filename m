From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia driver build failure on 21.05
Date: Fri, 06 Aug 2021 00:24:00 +0000
Message-ID: <132840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132840
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When trying to build the latest stable nvidia driver, the build fails. Presumably this is an upstream issue and we should down/upgrade.

This isn't the first time I've run into this; is there a way we could add CI to check if the nvidia drivers build before upgrading? Or introduce more strict upgrade checks? Clearly this upstream doesn't care much about whether their releases actually work, and yet it's a pretty basic system component that's really hard to work around if it breaks.

### Steps To Reproduce

Steps to reproduce the behavior:

1. Set
  - `services.xserver.videoDrivers = [ "nvidia" ];`
  - `nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (pkgs.lib.getName pkg) ["nvidia-x11" "nvidia-settings" "nvidia-persistenced"];`.
  - `boot.kernelPackages = pkgs.linuxPackages_latest;`
2. Build nixos system
3. See build failure

### Expected behavior

Nvidia drivers build successfully.

### Additional context

Build logs
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
Creating directory NVIDIA-Linux-x86_64-460.73.01
Verifying archive integrity... OK
Uncompressing NVIDIA Accelerated Graphics Driver for Linux-x86_64 460.73.01/nix/store/jp4d45iyixbj80cv24f60s3ww4q9v815-NVIDIA-Linux-x86_64-460.73.01.run: line 699: /build/makeself.GCpNItom/xz: No such file or directory
/nix/store/jp4d45iyixbj80cv24f60s3ww4q9v815-NVIDIA-Linux-x86_64-460.73.01.run: line 690: /dev/tty: No such device or address

/nix/store/rf2s4dz3g8p8n4p306k2nxg97411kixy-builder.sh: line 10:     6 Terminated              sh $src -x
./nvidia-settings.desktop
./LICENSE
./libnvidia-ifr.so.460.73.01
./libGLESv2_nvidia.so.460.73.01
./nvidia-persistenced
./libnvidia-glcore.so.460.73.01
./libnvidia-eglcore.so.460.73.01
./nvidia-cuda-mps-server
./nvidia-smi.1.gz
./libnvidia-cbl.so.460.73.01
./libnvidia-gtk3.so.460.73.01
./libnvcuvid.so.460.73.01
./libGLESv1_CM.so.1.2.0
./libnvidia-glvkspirv.so.460.73.01
./libglxserver_nvidia.so.460.73.01
./nvidia-hibernate.service
./libnvidia-ptxjitcompiler.so.460.73.01
./nvidia-cuda-mps-control.1.gz
./nvidia_layers.json
./libnvidia-gtk2.so.460.73.01
./libnvidia-opticalflow.so.460.73.01
./libnvidia-compiler.so.460.73.01
./nvidia-persistenced-init.tar.bz2
./libnvoptix.so.460.73.01
./libnvidia-cfg.so.460.73.01
./nvidia_drv.so
./mkprecompiled
./nvidia-drm-outputclass.conf
./libnvidia-egl-wayland.so.1.1.5
./10_nvidia_wayland.json
./nvidia-installer
./libnvidia-allocator.so.460.73.01
./libEGL.so.460.73.01
./nvidia-ngx-updater
./nvidia.icd
./libcuda.so.460.73.01
./libvdpau_nvidia.so.460.73.01
./nvidia-debugdump
./libnvidia-ml.so.460.73.01
./nvidia_icd.json
./nvidia-smi
./libglvnd_install_checker/
./libglvnd_install_checker/check-libglvnd-install.sh
./libglvnd_install_checker/glvnd_check
./libglvnd_install_checker/egl_dummy_vendor.json
./libglvnd_install_checker/libGLX_installcheck.so.0
./nvidia-cuda-mps-control
./nvidia-xconfig
./libOpenCL.so.1.0.0
./nvidia-settings.1.gz
./nvidia-modprobe.1.gz
./nvidia-application-profiles-460.73.01-key-documentation
./libGLESv2.so.2.1.0
./libOpenGL.so.0
./makeself.sh
./libGLdispatch.so.0
./nvidia-suspend.service
./nvidia-settings
./nvidia-persistenced.1.gz
./libnvidia-ngx.so.460.73.01
./supported-gpus/
./supported-gpus/LICENSE
./supported-gpus/supported-gpus.json
./nvidia-xconfig.1.gz
./libnvidia-glsi.so.460.73.01
./README.txt
./nvidia-application-profiles-460.73.01-rc
./libGL.so.1.7.0
./nvidia-resume.service
./libnvidia-tls.so.460.73.01
./10_nvidia.json
./libGLX_nvidia.so.460.73.01
./.manifest
./libGLESv1_CM_nvidia.so.460.73.01
./libnvidia-opencl.so.460.73.01
./libnvidia-rtcore.so.460.73.01
./libGLX.so.0
./nvidia-modprobe
./libEGL.so.1.1.0
./libEGL_nvidia.so.460.73.01
./libnvidia-fbc.so.460.73.01
./nvidia-settings.png
./pkg-history.txt
./libnvidia-encode.so.460.73.01
./32/
./32/libnvidia-ifr.so.460.73.01
./32/libGLESv2_nvidia.so.460.73.01
./32/libnvidia-glcore.so.460.73.01
./32/libnvidia-eglcore.so.460.73.01
./32/libnvcuvid.so.460.73.01
./32/libGLESv1_CM.so.1.2.0
./32/libnvidia-glvkspirv.so.460.73.01
./32/libnvidia-ptxjitcompiler.so.460.73.01
./32/libnvidia-opticalflow.so.460.73.01
./32/libnvidia-compiler.so.460.73.01
./32/libnvidia-allocator.so.460.73.01
./32/libcuda.so.460.73.01
./32/libvdpau_nvidia.so.460.73.01
./32/libnvidia-ml.so.460.73.01
./32/libglvnd_install_checker/
./32/libglvnd_install_checker/glvnd_check
./32/libglvnd_install_checker/libGLX_installcheck.so.0
./32/libOpenCL.so.1.0.0
./32/libGLESv2.so.2.1.0
./32/libOpenGL.so.0
./32/libGLdispatch.so.0
./32/libnvidia-glsi.so.460.73.01
./32/libGL.so.1.7.0
./32/libnvidia-tls.so.460.73.01
./32/libGLX_nvidia.so.460.73.01
./32/libGLESv1_CM_nvidia.so.460.73.01
./32/libnvidia-opencl.so.460.73.01
./32/libGLX.so.0
./32/libEGL.so.1.1.0
./32/libEGL_nvidia.so.460.73.01
./32/libnvidia-fbc.so.460.73.01
./32/libnvidia-encode.so.460.73.01
./nvidia-sleep.sh
./nvidia-bug-report.sh
./html/
./html/procinterface.html
./html/retpoline.html
./html/primerenderoffload.html
./html/framelock.html
./html/dma_issues.html
./html/supportedchips.html
./html/newusertips.html
./html/nvidiasettings.html
./html/installdriver.html
./html/commonproblems.html
./html/addressingcapabilities.html
./html/selectdriver.html
./html/nvidia-debugdump.html
./html/flippingubb.html
./html/index.html
./html/profiles.html
./html/programmingmodes.html
./html/dpi.html
./html/introduction.html
./html/faq.html
./html/displaydevicenames.html
./html/configlaptop.html
./html/installedcomponents.html
./html/nvidia-persistenced.html
./html/glxsupport.html
./html/randr14.html
./html/xrandrextension.html
./html/minimumrequirements.html
./html/xconfigoptions.html
./html/kms.html
./html/powermanagement.html
./html/knownissues.html
./html/installationandconfiguration.html
./html/configtwinview.html
./html/openglenvvariables.html
./html/depth30.html
./html/vdpausupport.html
./html/configmultxscreens.html
./html/nvidia-ml.html
./html/addtlresources.html
./html/appendices.html
./html/dynamicpowermanagement.html
./html/acknowledgements.html
./html/optimus.html
./html/audiosupport.html
./html/nvidia-smi.html
./html/i2c.html
./html/xcompositeextension.html
./html/xineramaglx.html
./html/egpu.html
./html/sli.html
./html/ngx.html
./html/editxconfig.html
./html/gpunames.html
./nvidia
./kernel/
./kernel/nvidia-uvm/
./kernel/nvidia-uvm/uvm_perf_thrashing.c
./kernel/nvidia-uvm/uvm_linux_ioctl.h
./kernel/nvidia-uvm/uvm_kvmalloc.c
./kernel/nvidia-uvm/uvm_range_group.h
./kernel/nvidia-uvm/uvm_global.h
./kernel/nvidia-uvm/uvm_mmu.h
./kernel/nvidia-uvm/uvm_gpu_non_replayable_faults.c
./kernel/nvidia-uvm/uvm_va_block.c
./kernel/nvidia-uvm/nvidia-uvm.Kbuild
./kernel/nvidia-uvm/uvm_gpu_replayable_faults.c
./kernel/nvidia-uvm/uvm_channel.h
./kernel/nvidia-uvm/uvm_peer_identity_mappings_test.c
./kernel/nvidia-uvm/uvm_push.c
./kernel/nvidia-uvm/uvm_range_group.c
./kernel/nvidia-uvm/uvm_lock.h
./kernel/nvidia-uvm/uvm_range_allocator.h
./kernel/nvidia-uvm/clc369.h
./kernel/nvidia-uvm/uvm_map_external.h
./kernel/nvidia-uvm/uvm_maxwell_host.c
./kernel/nvidia-uvm/uvm_va_space_mm.c
./kernel/nvidia-uvm/uvm_push_test.c
./kernel/nvidia-uvm/uvm_gpu_isr.h
./kernel/nvidia-uvm/uvm_rm_mem_test.c
./kernel/nvidia-uvm/clc3b5.h
./kernel/nvidia-uvm/uvm.c
./kernel/nvidia-uvm/uvm_range_allocator_test.c
./kernel/nvidia-uvm/uvm_perf_prefetch.c
./kernel/nvidia-uvm/clc076.h
./kernel/nvidia-uvm/uvm_ats_faults.h
./kernel/nvidia-uvm/uvm_pascal_ce.c
./kernel/nvidia-uvm/uvm_tracker.h
./kernel/nvidia-uvm/uvm_va_block_test.c
./kernel/nvidia-uvm/uvm_perf_events_test.c
./kernel/nvidia-uvm/uvm_gpu_isr.c
./kernel/nvidia-uvm/uvm_test.c
./kernel/nvidia-uvm/uvm.h
./kernel/nvidia-uvm/nvidia-uvm-sources.Kbuild
./kernel/nvidia-uvm/uvm_perf_utils.h
./kernel/nvidia-uvm/uvm_processors.h
./kernel/nvidia-uvm/uvm_tracker.c
./kernel/nvidia-uvm/uvm_perf_heuristics.h
./kernel/nvidia-uvm/uvm_perf_module.c
./kernel/nvidia-uvm/uvm_range_tree.h
./kernel/nvidia-uvm/clb0b5.h
./kernel/nvidia-uvm/uvm_ce_test.c
./kernel/nvidia-uvm/uvm_ats_ibm.h
./kernel/nvidia-uvm/uvm_thread_context_test.c
./kernel/nvidia-uvm/uvm_tools.h
./kernel/nvidia-uvm/uvm_user_channel.c
./kernel/nvidia-uvm/uvm_api.h
./kernel/nvidia-uvm/cla16f.h
./kernel/nvidia-uvm/uvm_pascal_host.c
./kernel/nvidia-uvm/uvm_rb_tree.c
./kernel/nvidia-uvm/clc46f.h
./kernel/nvidia-uvm/uvm_channel.c
./kernel/nvidia-uvm/clc5b5.h
./kernel/nvidia-uvm/uvm_rb_tree_test.c
./kernel/nvidia-uvm/uvm_turing_mmu.c
./kernel/nvidia-uvm/uvm_tools_init.h
./kernel/nvidia-uvm/uvm_gpu_semaphore_test.c
./kernel/nvidia-uvm/uvm_global.c
./kernel/nvidia-uvm/uvm_pascal_fault_buffer.c
./kernel/nvidia-uvm/uvm_rm_mem.c
./kernel/nvidia-uvm/uvm_page_tree_test.c
./kernel/nvidia-uvm/uvm_turing_fault_buffer.h
./kernel/nvidia-uvm/uvm_rb_tree.h
./kernel/nvidia-uvm/uvm_linux.c
./kernel/nvidia-uvm/uvm_mem_test.c
./kernel/nvidia-uvm/uvm_unit_test.h
./kernel/nvidia-uvm/uvm_kepler.c
./kernel/nvidia-uvm/uvm_range_tree_test.c
./kernel/nvidia-uvm/uvm_range_group_tree_test.c
./kernel/nvidia-uvm/clb069.h
./kernel/nvidia-uvm/uvm_ioctl.h
./kernel/nvidia-uvm/uvm_perf_module_test.c
./kernel/nvidia-uvm/uvm_maxwell.c
./kernel/nvidia-uvm/uvm_volta_access_counter_buffer.c
./kernel/nvidia-uvm/uvm_pmm_sysmem_test.c
./kernel/nvidia-uvm/clc365.h
./kernel/nvidia-uvm/uvm_debug_optimized.c
./kernel/nvidia-uvm/ctrl2080mc.h
./kernel/nvidia-uvm/uvm_pte_batch.c
./kernel/nvidia-uvm/uvm_va_space.c
./kernel/nvidia-uvm/uvm_mem.h
./kernel/nvidia-uvm/uvm_test_rng.h
./kernel/nvidia-uvm/uvm_mmu.c
./kernel/nvidia-uvm/uvm_extern_decl.h
./kernel/nvidia-uvm/uvm_perf_events.h
./kernel/nvidia-uvm/uvm_range_tree.c
./kernel/nvidia-uvm/uvm_linux.h
./kernel/nvidia-uvm/uvm_hal_types.h
./kernel/nvidia-uvm/uvm_pascal.c
./kernel/nvidia-uvm/uvm_kepler_mmu.c
./kernel/nvidia-uvm/uvm_pushbuffer.c
./kernel/nvidia-uvm/clc6b5.h
./kernel/nvidia-uvm/uvm_perf_utils.c
./kernel/nvidia-uvm/uvm_migrate.h
./kernel/nvidia-uvm/uvm_volta_mmu.c
./kernel/nvidia-uvm/uvm_thread_context.c
./kernel/nvidia-uvm/nvstatus.c
./kernel/nvidia-uvm/uvm_perf_events.c
./kernel/nvidia-uvm/uvm_lock_test.c
./kernel/nvidia-uvm/uvm_procfs.h
./kernel/nvidia-uvm/uvm_mmu_test.c
./kernel/nvidia-uvm/uvm_user_channel.h
./kernel/nvidia-uvm/uvm_ampere.c
./kernel/nvidia-uvm/uvm_fault_buffer_flush_test.c
./kernel/nvidia-uvm/uvm_pascal_mmu.c
./kernel/nvidia-uvm/uvm_get_rm_ptes_test.c
./kernel/nvidia-uvm/uvm_va_block.h
./kernel/nvidia-uvm/uvm_ampere_ce.c
./kernel/nvidia-uvm/uvm_pmm_gpu.c
./kernel/nvidia-uvm/uvm_kepler_host.c
./kernel/nvidia-uvm/uvm_types.h
./kernel/nvidia-uvm/uvm_kepler_ce.c
./kernel/nvidia-uvm/clb06f.h
./kernel/nvidia-uvm/uvm_procfs.c
./kernel/nvidia-uvm/clc06f.h
./kernel/nvidia-uvm/uvm_perf_thrashing.h
./kernel/nvidia-uvm/uvm_va_range.h
./kernel/nvidia-uvm/uvm_lock.c
./kernel/nvidia-uvm/uvm_va_space_mm.h
./kernel/nvidia-uvm/uvm_thread_context.h
./kernel/nvidia-uvm/uvm_tracker_test.c
./kernel/nvidia-uvm/uvm_gpu_access_counters.h
./kernel/nvidia-uvm/uvm_pmm_sysmem.h
./kernel/nvidia-uvm/uvm_range_allocator.c
./kernel/nvidia-uvm/uvm_turing.c
./kernel/nvidia-uvm/clc36f.h
./kernel/nvidia-uvm/uvm_pmm_test.c
./kernel/nvidia-uvm/uvm_migrate.c
./kernel/nvidia-uvm/uvm_pushbuffer.h
./kernel/nvidia-uvm/uvm_hmm.c
./kernel/nvidia-uvm/uvm_va_block_types.h
./kernel/nvidia-uvm/uvm_ampere_fault_buffer.h
./kernel/nvidia-uvm/uvm_pmm_sysmem.c
./kernel/nvidia-uvm/uvm_pmm_gpu.h
./kernel/nvidia-uvm/uvm_perf_utils_test.c
./kernel/nvidia-uvm/nv-kthread-q.c
./kernel/nvidia-uvm/hwref/
./kernel/nvidia-uvm/hwref/pascal/
./kernel/nvidia-uvm/hwref/pascal/gp100/
./kernel/nvidia-uvm/hwref/pascal/gp100/dev_fault.h
./kernel/nvidia-uvm/hwref/pascal/gp100/dev_mmu.h
./kernel/nvidia-uvm/hwref/pascal/gp100/dev_fb.h
./kernel/nvidia-uvm/hwref/turing/
./kernel/nvidia-uvm/hwref/turing/tu102/
./kernel/nvidia-uvm/hwref/turing/tu102/dev_fault.h
./kernel/nvidia-uvm/hwref/turing/tu102/dev_mmu.h
./kernel/nvidia-uvm/hwref/kepler/
./kernel/nvidia-uvm/hwref/kepler/gk104/
./kernel/nvidia-uvm/hwref/kepler/gk104/dev_mmu.h
./kernel/nvidia-uvm/hwref/ampere/
./kernel/nvidia-uvm/hwref/ampere/ga100/
./kernel/nvidia-uvm/hwref/ampere/ga100/dev_fault.h
./kernel/nvidia-uvm/hwref/ampere/ga100/dev_runlist.h
./kernel/nvidia-uvm/hwref/volta/
./kernel/nvidia-uvm/hwref/volta/gv100/
./kernel/nvidia-uvm/hwref/volta/gv100/dev_fault.h
./kernel/nvidia-uvm/hwref/volta/gv100/dev_mmu.h
./kernel/nvidia-uvm/hwref/volta/gv100/dev_fb.h
./kernel/nvidia-uvm/uvm_push_macros.h
./kernel/nvidia-uvm/uvm_tools.c
./kernel/nvidia-uvm/clc0b5.h
./kernel/nvidia-uvm/uvm_populate_pageable.c
./kernel/nvidia-uvm/uvm_gpu_non_replayable_faults.h
./kernel/nvidia-uvm/cla06f.h
./kernel/nvidia-uvm/uvm_migrate_pageable.c
./kernel/nvidia-uvm/cla0b5.h
./kernel/nvidia-uvm/uvm_populate_pageable.h
./kernel/nvidia-uvm/uvm_mem.c
./kernel/nvidia-uvm/clc1b5.h
./kernel/nvidia-uvm/uvm_map_external.c
./kernel/nvidia-uvm/uvm_gpu_replayable_faults.h
./kernel/nvidia-uvm/uvm_perf_heuristics.c
./kernel/nvidia-uvm/uvm_gpu_semaphore.h
./kernel/nvidia-uvm/uvm_common.h
./kernel/nvidia-uvm/uvm_push.h
./kernel/nvidia-uvm/uvm_forward_decl.h
./kernel/nvidia-uvm/uvm_perf_module.h
./kernel/nvidia-uvm/uvm_volta.c
./kernel/nvidia-uvm/cla06fsubch.h
./kernel/nvidia-uvm/uvm_ats_faults.c
./kernel/nvidia-uvm/uvm_migrate_pageable.h
./kernel/nvidia-uvm/uvm_hmm.h
./kernel/nvidia-uvm/uvm_tlb_batch.c
./kernel/nvidia-uvm/uvm_gpu.c
./kernel/nvidia-uvm/uvm_va_range.c
./kernel/nvidia-uvm/clc7b5.h
./kernel/nvidia-uvm/uvm_rm_mem.h
./kernel/nvidia-uvm/uvm_va_space.h
./kernel/nvidia-uvm/uvm_hal.c
./kernel/nvidia-uvm/uvm_tlb_batch.h
./kernel/nvidia-uvm/uvm_turing_host.c
./kernel/nvidia-uvm/uvm_perf_prefetch.h
./kernel/nvidia-uvm/uvm_kvmalloc_test.c
./kernel/nvidia-uvm/uvm_channel_test.c
./kernel/nvidia-uvm/uvm_volta_fault_buffer.h
./kernel/nvidia-uvm/uvm_test.h
./kernel/nvidia-uvm/uvm_common.c
./kernel/nvidia-uvm/uvm_pascal_fault_buffer.h
./kernel/nvidia-uvm/uvm_gpu_semaphore.c
./kernel/nvidia-uvm/uvm_test_ioctl.h
./kernel/nvidia-uvm/uvm_volta_host.c
./kernel/nvidia-uvm/clc56f.h
./kernel/nvidia-uvm/uvm_ats_ibm.c
./kernel/nvidia-uvm/uvm_ampere_mmu.c
./kernel/nvidia-uvm/nvCpuUuid.c
./kernel/nvidia-uvm/uvm_kvmalloc.h
./kernel/nvidia-uvm/uvm_gpu.h
./kernel/nvidia-uvm/uvm_test_rng.c
./kernel/nvidia-uvm/uvm_hal.h
./kernel/nvidia-uvm/uvm_pte_batch.h
./kernel/nvidia-uvm/uvm_policy.c
./kernel/nvidia-uvm/uvm_volta_fault_buffer.c
./kernel/nvidia-uvm/uvm_ampere_host.c
./kernel/nvidia-uvm/uvm_gpu_access_counters.c
./kernel/nvidia-uvm/nv-kthread-q-selftest.c
./kernel/nvidia-modeset/
./kernel/nvidia-modeset/nvkms.h
./kernel/nvidia-modeset/nvidia-modeset-linux.c
./kernel/nvidia-modeset/nvkms-ioctl.h
./kernel/nvidia-modeset/nvidia-modeset.Kbuild
./kernel/nvidia-modeset/nv-kthread-q.c
./kernel/nvidia-modeset/nvidia-modeset-os-interface.h
./kernel/nvidia-modeset/nv-modeset-kernel.o_binary
./kernel/nvidia-drm/
./kernel/nvidia-drm/nvidia-drm-utils.c
./kernel/nvidia-drm/nvidia-drm-fb.h
./kernel/nvidia-drm/nvidia-drm-prime-fence.c
./kernel/nvidia-drm/nvidia-drm.Kbuild
./kernel/nvidia-drm/nvidia-drm-ioctl.h
./kernel/nvidia-drm/nvidia-drm-drv.c
./kernel/nvidia-drm/nvidia-drm-helper.h
./kernel/nvidia-drm/nvidia-drm-gem-dma-buf.h
./kernel/nvidia-drm/nvidia-drm.c
./kernel/nvidia-drm/nvidia-drm-gem-user-memory.h
./kernel/nvidia-drm/nvidia-drm-conftest.h
./kernel/nvidia-drm/nvidia-drm-drv.h
./kernel/nvidia-drm/nvidia-drm-prime-fence.h
./kernel/nvidia-drm/nvidia-drm-os-interface.h
./kernel/nvidia-drm/nvidia-drm-priv.h
./kernel/nvidia-drm/nvidia-drm-gem-dma-buf.c
./kernel/nvidia-drm/nvidia-drm-connector.h
./kernel/nvidia-drm/nvidia-drm-modeset.h
./kernel/nvidia-drm/nvidia-drm-format.h
./kernel/nvidia-drm/nvidia-drm-gem-nvkms-memory.h
./kernel/nvidia-drm/nvidia-drm-encoder.c
./kernel/nvidia-drm/nvidia-drm-gem.h
./kernel/nvidia-drm/nvidia-drm-fb.c
./kernel/nvidia-drm/nvidia-drm-gem.c
./kernel/nvidia-drm/nv-pci-table.c
./kernel/nvidia-drm/nvidia-drm-linux.c
./kernel/nvidia-drm/nvidia-drm-crtc.h
./kernel/nvidia-drm/nvidia-drm-modeset.c
./kernel/nvidia-drm/nvidia-drm-crtc.c
./kernel/nvidia-drm/nvidia-dma-resv-helper.h
./kernel/nvidia-drm/nvidia-drm-connector.c
./kernel/nvidia-drm/nvidia-dma-fence-helper.h
./kernel/nvidia-drm/nvidia-drm-gem-user-memory.c
./kernel/nvidia-drm/nv-pci-table.h
./kernel/nvidia-drm/nvidia-drm-gem-nvkms-memory.c
./kernel/nvidia-drm/nvidia-drm-utils.h
./kernel/nvidia-drm/nvidia-drm-format.c
./kernel/nvidia-drm/nvidia-drm-encoder.h
./kernel/nvidia-drm/nvidia-drm-helper.c
./kernel/nvidia-drm/nvidia-drm.h
./kernel/Kbuild
./kernel/Makefile
./kernel/dkms.conf
./kernel/common/
./kernel/common/inc/
./kernel/common/inc/nv-procfs.h
./kernel/common/inc/conftest.h
./kernel/common/inc/nvmisc.h
./kernel/common/inc/nv-time.h
./kernel/common/inc/nv-misc.h
./kernel/common/inc/nv.h
./kernel/common/inc/nv-list-helpers.h
./kernel/common/inc/nv-ioctl.h
./kernel/common/inc/cpuopsys.h
./kernel/common/inc/nv-hypervisor.h
./kernel/common/inc/nv-pgprot.h
./kernel/common/inc/nvCpuUuid.h
./kernel/common/inc/nv-kref.h
./kernel/common/inc/nv-gpu-info.h
./kernel/common/inc/nv-mm.h
./kernel/common/inc/nvstatuscodes.h
./kernel/common/inc/nv-register-module.h
./kernel/common/inc/nv_uvm_types.h
./kernel/common/inc/nv-pci.h
./kernel/common/inc/nvstatus.h
./kernel/common/inc/nv-kthread-q.h
./kernel/common/inc/nv-pci-types.h
./kernel/common/inc/nv-modeset-interface.h
./kernel/common/inc/nvkms-api-types.h
./kernel/common/inc/nv-proto.h
./kernel/common/inc/nv_speculation_barrier.h
./kernel/common/inc/nv-lock.h
./kernel/common/inc/xapi-sdk.h
./kernel/common/inc/nv-caps.h
./kernel/common/inc/nvkms-format.h
./kernel/common/inc/nv-msi.h
./kernel/common/inc/os-interface.h
./kernel/common/inc/nv-ioctl-numa.h
./kernel/common/inc/nvgputypes.h
./kernel/common/inc/nvlimits.h
./kernel/common/inc/nv-timer.h
./kernel/common/inc/nv-hash.h
./kernel/common/inc/nv-kernel-interface-api.h
./kernel/common/inc/nv-retpoline.h
./kernel/common/inc/nv_uvm_interface.h
./kernel/common/inc/nv-linux.h
./kernel/common/inc/nvkms-kapi.h
./kernel/common/inc/nvtypes.h
./kernel/common/inc/os/
./kernel/common/inc/os/nv_memory_type.h
./kernel/common/inc/nv-memdbg.h
./kernel/common/inc/nv-ioctl-numbers.h
./kernel/conftest.sh
./kernel/nvidia/
./kernel/nvidia/linux_nvswitch.h
./kernel/nvidia/nv-p2p.c
./kernel/nvidia/nvlink_os.h
./kernel/nvidia/os-interface.c
./kernel/nvidia/nv-pat.c
./kernel/nvidia/nv-rsync.c
./kernel/nvidia/nvlink_export.h
./kernel/nvidia/export_nvswitch.h
./kernel/nvidia/nv-i2c.c
./kernel/nvidia/nv-p2p.h
./kernel/nvidia/nvlink_pci.h
./kernel/nvidia/nv-vtophys.c
./kernel/nvidia/nv-mmap.c
./kernel/nvidia/nvidia-sources.Kbuild
./kernel/nvidia/nv-vm.c
./kernel/nvidia/nv_gpu_ops.h
./kernel/nvidia/nv-modeset-interface.c
./kernel/nvidia/nv-cray.c
./kernel/nvidia/nvlink_proto.h
./kernel/nvidia/nv-reg.h
./kernel/nvidia/nv.c
./kernel/nvidia/nv-pci-table.c
./kernel/nvidia/nvlink_linux.c
./kernel/nvidia/os-mlock.c
./kernel/nvidia/nv-usermap.c
./kernel/nvidia/nvlink_caps.h
./kernel/nvidia/nvlink_errors.h
./kernel/nvidia/nv-acpi.c
./kernel/nvidia/nv-ibmnpu.h
./kernel/nvidia/nv-dma.c
./kernel/nvidia/nv-procfs.c
./kernel/nvidia/nv-ibmnpu.c
./kernel/nvidia/nvlink_common.h
./kernel/nvidia/nv-kernel.o_binary
./kernel/nvidia/nv-pci.c
./kernel/nvidia/nv-report-err.h
./kernel/nvidia/nvidia.Kbuild
./kernel/nvidia/os-registry.c
./kernel/nvidia/nv-frontend.h
./kernel/nvidia/nv-pci-table.h
./kernel/nvidia/nv-kthread-q.c
./kernel/nvidia/nvlink_caps.c
./kernel/nvidia/os-usermap.c
./kernel/nvidia/nv-memdbg.c
./kernel/nvidia/linux_nvswitch.c
./kernel/nvidia/nvlink_linux.h
./kernel/nvidia/nv_uvm_interface.c
./kernel/nvidia/rmp2pdefines.h
./kernel/nvidia/nv-rsync.h
./kernel/nvidia/nv-report-err.c
./kernel/nvidia/ioctl_common_nvswitch.h
./kernel/nvidia/nv-pat.h
./kernel/nvidia/procfs_nvswitch.c
./kernel/nvidia/nv-msi.c
./kernel/nvidia/ioctl_nvswitch.h
./kernel/nvidia/os-pci.c
./kernel/nvidia/nv-caps.c
./kernel/nvidia/nv-frontend.c
./NVIDIA_Changelog
./makeself-help-script.sh
./nvidia-installer.1.gz
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1617315452 of file ./.manifest
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Building linux driver against kernel: /nix/store/zbc1cq2y4dkgfhxjmv7q5441v0jviyrb-linux-5.13.6-dev
make[1]: Entering directory '/nix/store/zbc1cq2y4dkgfhxjmv7q5441v0jviyrb-linux-5.13.6-dev/lib/modules/5.13.6/source'
make[2]: Entering directory '/nix/store/zbc1cq2y4dkgfhxjmv7q5441v0jviyrb-linux-5.13.6-dev/lib/modules/5.13.6/build'
  SYMLINK /build/kernel/nvidia/nv-kernel.o
  SYMLINK /build/kernel/nvidia-modeset/nv-modeset-kernel.o
 CONFTEST: hash__remap_4k_pfn
 CONFTEST: set_pages_uc
 CONFTEST: list_is_first
 CONFTEST: set_memory_uc
 CONFTEST: set_memory_array_uc
 CONFTEST: set_pages_array_uc
 CONFTEST: acquire_console_sem
 CONFTEST: console_lock
 CONFTEST: ioremap_cache
 CONFTEST: ioremap_wc
 CONFTEST: acpi_walk_namespace
 CONFTEST: sg_alloc_table
 CONFTEST: pci_get_domain_bus_and_slot
 CONFTEST: get_num_physpages
 CONFTEST: efi_enabled
 CONFTEST: pde_data
 CONFTEST: proc_remove
 CONFTEST: pm_vt_switch_required
 CONFTEST: xen_ioemu_inject_msi
 CONFTEST: phys_to_dma
 CONFTEST: get_dma_ops
 CONFTEST: dma_attr_macros
 CONFTEST: dma_map_page_attrs
 CONFTEST: write_cr4
 CONFTEST: of_get_property
 CONFTEST: of_find_node_by_phandle
 CONFTEST: of_node_to_nid
 CONFTEST: pnv_pci_get_npu_dev
 CONFTEST: of_get_ibm_chip_id
 CONFTEST: node_end_pfn
 CONFTEST: pci_bus_address
 CONFTEST: pci_stop_and_remove_bus_device
 CONFTEST: pci_remove_bus_device
 CONFTEST: register_cpu_notifier
 CONFTEST: cpuhp_setup_state
 CONFTEST: dma_map_resource
 CONFTEST: backlight_device_register
 CONFTEST: get_backlight_device_by_name
 CONFTEST: timer_setup
 CONFTEST: pci_enable_msix_range
 CONFTEST: kernel_read_has_pointer_pos_arg
 CONFTEST: kernel_write
 CONFTEST: kthread_create_on_node
 CONFTEST: of_find_matching_node
 CONFTEST: dev_is_pci
 CONFTEST: dma_direct_map_resource
 CONFTEST: tegra_get_platform
 CONFTEST: tegra_bpmp_send_receive
 CONFTEST: flush_cache_all
 CONFTEST: vmf_insert_pfn
 CONFTEST: jiffies_to_timespec
 CONFTEST: ktime_get_raw_ts64
 CONFTEST: ktime_get_real_ts64
 CONFTEST: full_name_hash
 CONFTEST: hlist_for_each_entry
 CONFTEST: pci_enable_atomic_ops_to_root
 CONFTEST: vga_tryget
 CONFTEST: pgprot_decrypted
 CONFTEST: iterate_fd
 CONFTEST: seq_read_iter
 CONFTEST: address_space_init_once
 CONFTEST: kbasename
 CONFTEST: vzalloc
 CONFTEST: wait_on_bit_lock_argument_count
 CONFTEST: bitmap_clear
 CONFTEST: usleep_range
 CONFTEST: radix_tree_empty
 CONFTEST: radix_tree_replace_slot
 CONFTEST: pnv_npu2_init_context
 CONFTEST: cpumask_of_node
 CONFTEST: drm_dev_unref
 CONFTEST: drm_reinit_primary_mode_group
 CONFTEST: get_user_pages_remote
 CONFTEST: get_user_pages
 CONFTEST: drm_gem_object_lookup
 CONFTEST: drm_atomic_state_ref_counting
 CONFTEST: drm_driver_has_gem_prime_res_obj
 CONFTEST: drm_atomic_helper_connector_dpms
 CONFTEST: drm_connector_funcs_have_mode_in_name
 CONFTEST: drm_framebuffer_get
 CONFTEST: drm_gem_object_get
 CONFTEST: drm_dev_put
 CONFTEST: drm_format_num_planes
 CONFTEST: drm_connector_for_each_possible_encoder
 CONFTEST: drm_rotation_available
 CONFTEST: drm_vma_offset_exact_lookup_locked
 CONFTEST: drm_gem_object_put_unlocked
 CONFTEST: is_export_symbol_gpl_of_node_to_nid
 CONFTEST: is_export_symbol_gpl_sme_active
 CONFTEST: is_export_symbol_present_swiotlb_map_sg_attrs
 CONFTEST: is_export_symbol_present_swiotlb_dma_ops
 CONFTEST: is_export_symbol_present___close_fd
 CONFTEST: is_export_symbol_present_close_fd
 CONFTEST: is_export_symbol_present_get_unused_fd
 CONFTEST: is_export_symbol_present_get_unused_fd_flags
 CONFTEST: is_export_symbol_present_screen_info
 CONFTEST: is_export_symbol_present_nvhost_get_default_device
 CONFTEST: is_export_symbol_present_nvhost_syncpt_unit_interface_get_byte_offset
 CONFTEST: is_export_symbol_present_nvhost_syncpt_unit_interface_get_aperture
 CONFTEST: is_export_symbol_present_tegra_dce_register_ipc_client
 CONFTEST: is_export_symbol_present_tegra_dce_unregister_ipc_client
 CONFTEST: is_export_symbol_present_tegra_dce_client_ipc_send_recv
 CONFTEST: is_export_symbol_present_dram_clk_to_mc_clk
 CONFTEST: is_export_symbol_present_get_dram_num_channels
 CONFTEST: is_export_symbol_present_tegra_dram_types
 CONFTEST: is_export_symbol_present_kthread_create_on_node
 CONFTEST: acpi_op_remove
 CONFTEST: outer_flush_all
 CONFTEST: file_operations
 CONFTEST: file_inode
 CONFTEST: kuid_t
 CONFTEST: dma_ops
 CONFTEST: swiotlb_dma_ops
 CONFTEST: noncoherent_swiotlb_dma_ops
 CONFTEST: vm_fault_has_address
 CONFTEST: backlight_properties_type
 CONFTEST: vm_insert_pfn_prot
 CONFTEST: vmf_insert_pfn_prot
 CONFTEST: vm_ops_fault_removed_vma_arg
 CONFTEST: vmbus_channel_has_ringbuffer_page
 CONFTEST: device_driver_of_match_table
 CONFTEST: device_of_node
 CONFTEST: node_states_n_memory
 CONFTEST: kmem_cache_has_kobj_remove_work
 CONFTEST: sysfs_slab_unlink
 CONFTEST: proc_ops
 CONFTEST: timespec64
 CONFTEST: vmalloc_has_pgprot_t_arg
 CONFTEST: acpi_fadt_low_power_s0
 CONFTEST: mm_has_mmap_lock
 CONFTEST: pci_channel_state
 CONFTEST: address_space
 CONFTEST: backing_dev_info
 CONFTEST: mm_context_t
 CONFTEST: vm_fault_t
 CONFTEST: mmu_notifier_ops_invalidate_range
 CONFTEST: drm_bus_present
 CONFTEST: drm_bus_has_bus_type
 CONFTEST: drm_bus_has_get_irq
 CONFTEST: drm_bus_has_get_name
 CONFTEST: drm_driver_has_device_list
 CONFTEST: drm_driver_has_legacy_dev_list
 CONFTEST: drm_driver_has_set_busid
 CONFTEST: drm_crtc_state_has_connectors_changed
 CONFTEST: drm_init_function_args
 CONFTEST: drm_helper_mode_fill_fb_struct
 CONFTEST: drm_master_drop_has_from_release_arg
 CONFTEST: drm_driver_unload_has_int_return_type
 CONFTEST: drm_atomic_helper_crtc_destroy_state_has_crtc_arg
 CONFTEST: drm_mode_object_find_has_file_priv_arg
 CONFTEST: dma_buf_owner
 CONFTEST: drm_connector_list_iter
 CONFTEST: drm_atomic_helper_swap_state_has_stall_arg
 CONFTEST: drm_driver_prime_flag_present
 CONFTEST: drm_gem_object_has_resv
 CONFTEST: drm_crtc_state_has_async_flip
 CONFTEST: drm_crtc_state_has_pageflip_flags
 CONFTEST: drm_format_modifiers_present
 CONFTEST: drm_vma_node_is_allowed_has_tag_arg
 CONFTEST: drm_vma_offset_node_has_readonly
 CONFTEST: drm_display_mode_has_vrefresh
 CONFTEST: drm_driver_master_set_has_int_return_type
 CONFTEST: drm_driver_has_gem_free_object
 CONFTEST: drm_prime_pages_to_sg_has_drm_device_arg
 CONFTEST: drm_driver_has_gem_prime_callbacks
 CONFTEST: drm_crtc_atomic_check_has_atomic_state_arg
 CONFTEST: drm_gem_object_vmap_has_map_arg
 CONFTEST: dom0_kernel_present
 CONFTEST: nvidia_vgpu_kvm_build
 CONFTEST: nvidia_grid_build
 CONFTEST: nvidia_grid_csp_build
 CONFTEST: pm_runtime_available
 CONFTEST: pci_class_multimedia_hd_audio
 CONFTEST: drm_available
 CONFTEST: drm_atomic_available
 CONFTEST: is_export_symbol_gpl_refcount_inc
 CONFTEST: is_export_symbol_gpl_refcount_dec_and_test
 CONFTEST: drm_alpha_blending_available
  CC [M]  /build/kernel/nvidia/nv-frontend.o
  CC [M]  /build/kernel/nvidia/nv.o
  CC [M]  /build/kernel/nvidia/nv-pci.o
  CC [M]  /build/kernel/nvidia/nv-acpi.o
  CC [M]  /build/kernel/nvidia/nv-cray.o
  CC [M]  /build/kernel/nvidia/nv-dma.o
  CC [M]  /build/kernel/nvidia/nv-i2c.o
  CC [M]  /build/kernel/nvidia/nv-mmap.o
  CC [M]  /build/kernel/nvidia/nv-p2p.o
  CC [M]  /build/kernel/nvidia/nv-pat.o
  CC [M]  /build/kernel/nvidia/nv-procfs.o
  CC [M]  /build/kernel/nvidia/nv-usermap.o
  CC [M]  /build/kernel/nvidia/nv-vm.o
  CC [M]  /build/kernel/nvidia/nv-vtophys.o
  CC [M]  /build/kernel/nvidia/os-interface.o
  CC [M]  /build/kernel/nvidia/os-mlock.o
  CC [M]  /build/kernel/nvidia/os-pci.o
  CC [M]  /build/kernel/nvidia/os-registry.o
  CC [M]  /build/kernel/nvidia/os-usermap.o
  CC [M]  /build/kernel/nvidia/nv-modeset-interface.o
  CC [M]  /build/kernel/nvidia/nv-pci-table.o
  CC [M]  /build/kernel/nvidia/nv-kthread-q.o
  CC [M]  /build/kernel/nvidia/nv-memdbg.o
  CC [M]  /build/kernel/nvidia/nv-ibmnpu.o
  CC [M]  /build/kernel/nvidia/nv-report-err.o
  CC [M]  /build/kernel/nvidia/nv-rsync.o
  CC [M]  /build/kernel/nvidia/nv-msi.o
  CC [M]  /build/kernel/nvidia/nv-caps.o
  CC [M]  /build/kernel/nvidia/nv_uvm_interface.o
  CC [M]  /build/kernel/nvidia/nvlink_linux.o
  CC [M]  /build/kernel/nvidia/nvlink_caps.o
  CC [M]  /build/kernel/nvidia/linux_nvswitch.o
  CC [M]  /build/kernel/nvidia/procfs_nvswitch.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_common.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_linux.o
  CC [M]  /build/kernel/nvidia-uvm/nvstatus.o
  CC [M]  /build/kernel/nvidia-uvm/nvCpuUuid.o
  CC [M]  /build/kernel/nvidia-uvm/nv-kthread-q.o
  CC [M]  /build/kernel/nvidia-uvm/nv-kthread-q-selftest.o
  CC [M]  /build/kernel/nvidia-uvm/uvm.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_tools.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_global.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_gpu.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_gpu_isr.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_procfs.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_va_space.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_va_space_mm.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_gpu_semaphore.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_mem.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_rm_mem.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_channel.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_lock.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_hal.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_range_tree.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_rb_tree.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_range_allocator.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_va_range.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_va_block.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_range_group.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_gpu_replayable_faults.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_gpu_non_replayable_faults.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_gpu_access_counters.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_perf_events.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_perf_module.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_mmu.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_pte_batch.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_tlb_batch.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_push.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_pushbuffer.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_thread_context.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_tracker.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_kepler.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_kepler_ce.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_kepler_host.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_kepler_mmu.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_maxwell.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_maxwell_host.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_pascal.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_pascal_ce.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_pascal_host.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_pascal_mmu.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_pascal_fault_buffer.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_volta_host.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_volta_mmu.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_volta.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_volta_fault_buffer.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_volta_access_counter_buffer.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_turing.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_turing_mmu.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_turing_host.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_ampere.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_ampere_ce.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_ampere_host.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_ampere_mmu.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_policy.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_perf_utils.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_kvmalloc.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_pmm_sysmem.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_pmm_gpu.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_migrate.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_populate_pageable.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_migrate_pageable.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_map_external.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_user_channel.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_hmm.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_perf_heuristics.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_perf_thrashing.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_perf_prefetch.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_ats_ibm.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_ats_faults.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_test.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_test_rng.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_range_tree_test.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_range_allocator_test.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_gpu_semaphore_test.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_mem_test.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_rm_mem_test.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_page_tree_test.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_tracker_test.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_push_test.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_channel_test.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_ce_test.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_lock_test.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_perf_utils_test.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_kvmalloc_test.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_pmm_test.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_pmm_sysmem_test.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_perf_events_test.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_perf_module_test.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_get_rm_ptes_test.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_fault_buffer_flush_test.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_mmu_test.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_peer_identity_mappings_test.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_range_group_tree_test.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_va_block_test.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_thread_context_test.o
  CC [M]  /build/kernel/nvidia-uvm/uvm_rb_tree_test.o
  CC [M]  /build/kernel/nvidia-modeset/nvidia-modeset-linux.o
  CC [M]  /build/kernel/nvidia-modeset/nv-kthread-q.o
  CC [M]  /build/kernel/nvidia-drm/nvidia-drm.o
  CC [M]  /build/kernel/nvidia-drm/nvidia-drm-drv.o
  CC [M]  /build/kernel/nvidia-drm/nvidia-drm-utils.o
  CC [M]  /build/kernel/nvidia-drm/nvidia-drm-crtc.o
  CC [M]  /build/kernel/nvidia-drm/nvidia-drm-connector.o
  CC [M]  /build/kernel/nvidia-drm/nvidia-drm-encoder.o
  CC [M]  /build/kernel/nvidia-drm/nvidia-drm-gem.o
  CC [M]  /build/kernel/nvidia-drm/nvidia-drm-fb.o
  CC [M]  /build/kernel/nvidia-drm/nvidia-drm-modeset.o
  CC [M]  /build/kernel/nvidia-drm/nvidia-drm-prime-fence.o
  CC [M]  /build/kernel/nvidia-drm/nvidia-drm-linux.o
  CC [M]  /build/kernel/nvidia-drm/nvidia-drm-helper.o
  CC [M]  /build/kernel/nvidia-drm/nv-pci-table.o
/build/kernel/nvidia-drm/nvidia-drm-crtc.c:311:23: error: initialization of 'int (*)(struct drm_plane *, struct drm_atomic_state *)' from incompatible pointer type 'int (*)(struct drm_plane *, struct drm_plane_state *)' []8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Werror=incompatible-pointer-types]8;;]
  311 |     .atomic_check   = nv_drm_plane_atomic_check,
      |                       ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/kernel/nvidia-drm/nvidia-drm-crtc.c:311:23: note: (near initialization for 'nv_plane_helper_funcs.atomic_check')
/build/kernel/nvidia-drm/nvidia-drm-crtc.c:312:23: error: initialization of 'void (*)(struct drm_plane *, struct drm_atomic_state *)' from incompatible pointer type 'void (*)(struct drm_plane *, struct drm_plane_state *)' []8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Werror=incompatible-pointer-types]8;;]
  312 |     .atomic_update  = nv_drm_plane_atomic_update,
      |                       ^~~~~~~~~~~~~~~~~~~~~~~~~~
/build/kernel/nvidia-drm/nvidia-drm-crtc.c:312:23: note: (near initialization for 'nv_plane_helper_funcs.atomic_update')
/build/kernel/nvidia-drm/nvidia-drm-crtc.c:313:23: error: initialization of 'void (*)(struct drm_plane *, struct drm_atomic_state *)' from incompatible pointer type 'void (*)(struct drm_plane *, struct drm_plane_state *)' []8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Werror=incompatible-pointer-types]8;;]
  313 |     .atomic_disable = nv_drm_plane_atomic_disable,
      |                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/kernel/nvidia-drm/nvidia-drm-crtc.c:313:23: note: (near initialization for 'nv_plane_helper_funcs.atomic_disable')
  CC [M]  /build/kernel/nvidia-drm/nvidia-drm-gem-nvkms-memory.o
  CC [M]  /build/kernel/nvidia-drm/nvidia-drm-gem-user-memory.o
  CC [M]  /build/kernel/nvidia-drm/nvidia-drm-gem-dma-buf.o
cc1: some warnings being treated as errors
make[3]: *** [/nix/store/zbc1cq2y4dkgfhxjmv7q5441v0jviyrb-linux-5.13.6-dev/lib/modules/5.13.6/source/scripts/Makefile.build:273: /build/kernel/nvidia-drm/nvidia-drm-crtc.o] Error 1
make[3]: *** Waiting for unfinished jobs....
/build/kernel/nvidia-drm/nvidia-drm-modeset.c: In function '__will_generate_flip_event':
/build/kernel/nvidia-drm/nvidia-drm-modeset.c:96:23: warning: unused variable 'primary_plane' []8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-variable-Wunused-variable]8;;]
   96 |     struct drm_plane *primary_plane = crtc->primary;
      |                       ^~~~~~~~~~~~~
make[2]: *** [/nix/store/zbc1cq2y4dkgfhxjmv7q5441v0jviyrb-linux-5.13.6-dev/lib/modules/5.13.6/source/Makefile:1853: /build/kernel] Error 2
make[2]: Leaving directory '/nix/store/zbc1cq2y4dkgfhxjmv7q5441v0jviyrb-linux-5.13.6-dev/lib/modules/5.13.6/build'
make[1]: *** [Makefile:220: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/zbc1cq2y4dkgfhxjmv7q5441v0jviyrb-linux-5.13.6-dev/lib/modules/5.13.6/source'
make: *** [Makefile:80: modules] Error 2
```
### Notify maintainers

- @baracoder
  - Package maintainer
- @pimeys
  - Made commit e4f3e9b0093b9ec35bc3f6fc29a0935d541decaa which seems to be the source, though I have no idea how it only started affecting me now.

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.17, NixOS, 21.05.20210721.63ee5cd (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `""`
 - channels(tlater): `""`
 - nixpkgs: `/nix/store/p0gjrispc1pcll924q49dj5aqrnfg5a7-source`

Flake lockfile: https://github.com/TLATER/nixos-hosts/blob/830b50a0c7f8ce3f196014773202833adffd8bd7/flake.lock

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132840

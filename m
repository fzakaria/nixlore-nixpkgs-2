From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unable to resume from suspend
Date: Mon, 19 Apr 2021 04:28:44 +0000
Message-ID: <119843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119843
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When i suspend my system and try to resume again by hitting a key on the keyboard, the computer turns on (power supply clicks, fans turn on) but the screen stays black.

I have to turn it off hard by holding the power button for several seconds, to start it clean.

I'm able to reproduce it reliably with the provided steps to reproduce.

When RAM is not full, i don't have this issue.

There are also mentions of `amdgpu`. Maybe it could be related to that?

In any case, this looks like a kernel/driver issue and not caused by nixos itself.

  This is the log from the time i suspended:
```
Apr 18 10:41:22 gaming io.elementary.wingpanel.desktop[43402]: JavaScript warning: https://s3-eu-central-1.amazonaws.com/prod.iqdcontroller.iqdigital/cdn_wissenschaft_dt/live/iqadcontroller.js.gz, line 7: unreachable code after return statement
Apr 18 10:44:51 gaming io.elementary.wingpanel.desktop[43233]: ###!!! [Parent][RunMessage] Error: Channel closing: too late to send/recv, messages will be lost
Apr 18 10:46:37 gaming io.elementary.wingpanel.desktop[43379]: JavaScript error: resource://gre/modules/XULStore.jsm, line 66: Error: Can't find profile directory.
Apr 18 10:46:37 gaming io.elementary.wingpanel.desktop[43379]: JavaScript error: resource://gre/modules/XULStore.jsm, line 66: Error: Can't find profile directory.
Apr 18 10:46:47 gaming ModemManager[2134]: <info>  [sleep-monitor] system is about to suspend
Apr 18 10:46:47 gaming dbus-daemon[772]: [system] Activating via systemd: service name='org.freedesktop.nm_dispatcher' unit='dbus-org.freedesktop.nm-dispatcher.service' requested by ':1.6' (uid=0 pid=773 comm="/nix/store/5xmawzdfqv584kl5xhr9pbh9cdq5mawk-networ" label="kernel")
Apr 18 10:46:47 gaming systemd[1]: Starting Network Manager Script Dispatcher Service...
Apr 18 10:46:47 gaming .wingpanel-wrap[2014]: DisplayWidget.vala:159: Unknown network state, cannot show the good icon: NETWORK_STATE_FAILED_WIRED
Apr 18 10:46:47 gaming dbus-daemon[772]: [system] Successfully activated service 'org.freedesktop.nm_dispatcher'
Apr 18 10:46:47 gaming systemd[1]: Started Network Manager Script Dispatcher Service.
Apr 18 10:46:47 gaming kernel: r8169 0000:04:00.0 enp4s0: Link is Down
Apr 18 10:46:47 gaming .gsd-sharing-wr[1865]: Failed to StopUnit service: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit gnome-user-share-webdav.service not loaded.
Apr 18 10:46:47 gaming .gsd-sharing-wr[1865]: Failed to StopUnit service: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit gnome-remote-desktop.service not loaded.
Apr 18 10:46:47 gaming .gsd-sharing-wr[1865]: Failed to StopUnit service: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit vino-server.service not loaded.
Apr 18 10:46:47 gaming .wingpanel-wrap[2014]: DisplayWidget.vala:159: Unknown network state, cannot show the good icon: NETWORK_STATE_FAILED_WIRED
Apr 18 10:46:47 gaming systemd[1]: Starting Pre-Sleep Actions...
Apr 18 10:46:47 gaming systemd[1]: pre-sleep.service: Succeeded.
Apr 18 10:46:47 gaming systemd[1]: Finished Pre-Sleep Actions.
Apr 18 10:46:47 gaming systemd[1]: Reached target Sleep.
Apr 18 10:46:47 gaming systemd[1]: Starting Suspend...
Apr 18 10:46:47 gaming systemd-sleep[53955]: Suspending system...
Apr 18 10:46:47 gaming kernel: PM: suspend entry (deep)
Apr 18 10:46:47 gaming systemd[1]: syncthing-resume.service: Succeeded.
Apr 18 10:46:48 gaming kernel: Filesystems sync: 0.035 seconds
```
  This is the log from the time i tried to resume:
```
Apr 18 10:46:48 gaming kernel: Filesystems sync: 0.035 seconds
Apr 19 05:11:28 gaming kernel: Freezing user space processes ... (elapsed 0.001 seconds) done.
Apr 19 05:11:28 gaming kernel: OOM killer disabled.
Apr 19 05:11:28 gaming kernel: Freezing remaining freezable tasks ... (elapsed 0.000 seconds) done.
Apr 19 05:11:28 gaming kernel: printk: Suspending console(s) (use no_console_suspend to debug)
Apr 19 05:11:28 gaming kernel: serial 00:01: disabled
Apr 19 05:11:28 gaming kernel: sd 4:0:0:0: [sda] Synchronizing SCSI cache
Apr 19 05:11:28 gaming kernel: sd 4:0:0:0: [sda] Stopping disk
Apr 19 05:11:28 gaming kernel: kworker/u32:13: page allocation failure: order:0, mode:0x104c02(GFP_NOIO|__GFP_HIGHMEM|__GFP_RETRY_MAYFAIL|__GFP_HARDWALL), nodemask=(null),cpuset=/,mems_allowed=0
Apr 19 05:11:28 gaming kernel: CPU: 12 PID: 53970 Comm: kworker/u32:13 Not tainted 5.10.29 #1-NixOS
Apr 19 05:11:28 gaming kernel: Hardware name: Gigabyte Technology Co., Ltd. Z390 UD/Z390 UD, BIOS F6 01/16/2019
Apr 19 05:11:28 gaming kernel: Workqueue: events_unbound async_run_entry_fn
Apr 19 05:11:28 gaming kernel: Call Trace:
Apr 19 05:11:28 gaming kernel:  dump_stack+0x6b/0x83
Apr 19 05:11:28 gaming kernel:  warn_alloc.cold+0x78/0xdc
Apr 19 05:11:28 gaming kernel:  ? unreserve_highatomic_pageblock+0x192/0x1d0
Apr 19 05:11:28 gaming kernel:  __alloc_pages_slowpath.constprop.0+0xc6e/0xca0
Apr 19 05:11:28 gaming kernel:  __alloc_pages_nodemask+0x308/0x340
Apr 19 05:11:28 gaming kernel:  ttm_alloc_new_pages.isra.0+0x98/0x2f0 [ttm]
Apr 19 05:11:28 gaming kernel:  ttm_pool_populate.part.0+0xaf/0x480 [ttm]
Apr 19 05:11:28 gaming kernel:  ttm_populate_and_map_pages+0x4a/0x1d0 [ttm]
Apr 19 05:11:28 gaming kernel:  ttm_tt_populate+0x2b/0x80 [ttm]
Apr 19 05:11:28 gaming kernel:  ttm_bo_handle_move_mem+0x42b/0x460 [ttm]
Apr 19 05:11:28 gaming kernel:  ttm_bo_evict+0x120/0x170 [ttm]
Apr 19 05:11:28 gaming kernel:  ttm_mem_evict_first+0x10c/0x3b0 [ttm]
Apr 19 05:11:28 gaming kernel:  ttm_resource_manager_force_list_clean+0xb9/0x1d0 [ttm]
Apr 19 05:11:28 gaming kernel:  amdgpu_device_suspend+0x8b/0x2a0 [amdgpu]
Apr 19 05:11:28 gaming kernel:  pci_pm_suspend+0x74/0x160
Apr 19 05:11:28 gaming kernel:  ? pci_pm_freeze+0xb0/0xb0
Apr 19 05:11:28 gaming kernel:  dpm_run_callback+0x4c/0x120
Apr 19 05:11:28 gaming kernel:  __device_suspend+0xfa/0x410
Apr 19 05:11:28 gaming kernel:  async_suspend+0x1b/0x90
Apr 19 05:11:28 gaming kernel:  async_run_entry_fn+0x37/0x140
Apr 19 05:11:28 gaming kernel:  process_one_work+0x1df/0x370
Apr 19 05:11:28 gaming kernel:  worker_thread+0x50/0x400
Apr 19 05:11:28 gaming kernel:  ? process_one_work+0x370/0x370
Apr 19 05:11:28 gaming kernel:  kthread+0x11b/0x140
Apr 19 05:11:28 gaming kernel:  ? __kthread_bind_mask+0x60/0x60
Apr 19 05:11:28 gaming kernel:  ret_from_fork+0x22/0x30
Apr 19 05:11:28 gaming kernel: Mem-Info:
Apr 19 05:11:28 gaming kernel: active_anon:2 inactive_anon:7362988 isolated_anon:0
                                active_file:117 inactive_file:152 isolated_file:0
                                unevictable:20 dirty:52 writeback:0
                                slab_reclaimable:43643 slab_unreclaimable:41377
                                mapped:135 shmem:2312044 pagetables:38398 bounce:0
                                free:100456 free_pcp:0 free_cma:0
Apr 19 05:11:28 gaming kernel: Node 0 active_anon:8kB inactive_anon:29451952kB active_file:468kB inactive_file:608kB unevictable:80kB isolated(anon):0kB isolated(file):0kB mapped:540kB dirty:208kB writeback:0kB shmem:9248176kB shmem_thp: 0kB shmem_pmdmapped: 0kB anon_thp: 16384kB writeback_tmp:0kB kernel_stack:27904kB all_unreclaimable? no
Apr 19 05:11:28 gaming kernel: Node 0 DMA free:15900kB min:32kB low:44kB high:56kB reserved_highatomic:0KB active_anon:0kB inactive_anon:0kB active_file:0kB inactive_file:0kB unevictable:0kB writepending:0kB present:15984kB managed:15900kB mlocked:0kB pagetables:0kB bounce:0kB free_pcp:0kB local_pcp:0kB free_cma:0kB
Apr 19 05:11:28 gaming kernel: lowmem_reserve[]: 0 891 32013 32013 32013
Apr 19 05:11:28 gaming kernel: Node 0 DMA32 free:126368kB min:1880kB low:2792kB high:3704kB reserved_highatomic:0KB active_anon:0kB inactive_anon:741048kB active_file:0kB inactive_file:0kB unevictable:0kB writepending:0kB present:996632kB managed:931096kB mlocked:0kB pagetables:1904kB bounce:0kB free_pcp:0kB local_pcp:0kB free_cma:0kB
Apr 19 05:11:28 gaming kernel: lowmem_reserve[]: 0 0 31122 31122 31122
Apr 19 05:11:28 gaming kernel: Node 0 Normal free:259556kB min:259772kB low:291640kB high:323508kB reserved_highatomic:0KB active_anon:8kB inactive_anon:28710876kB active_file:468kB inactive_file:608kB unevictable:80kB writepending:208kB present:32473088kB managed:31874352kB mlocked:80kB pagetables:151688kB bounce:0kB free_pcp:0kB local_pcp:0kB free_cma:0kB
Apr 19 05:11:28 gaming kernel: lowmem_reserve[]: 0 0 0 0 0
Apr 19 05:11:28 gaming kernel: Node 0 DMA: 1*4kB (U) 1*8kB (U) 1*16kB (U) 0*32kB 2*64kB (U) 1*128kB (U) 1*256kB (U) 0*512kB 1*1024kB (U) 1*2048kB (M) 3*4096kB (M) = 15900kB
Apr 19 05:11:28 gaming kernel: Node 0 DMA32: 2734*4kB (ME) 945*8kB (UME) 452*16kB (ME) 233*32kB (UME) 140*64kB (ME) 46*128kB (ME) 10*256kB (UME) 4*512kB (ME) 0*1024kB 2*2048kB (E) 17*4096kB (M) = 126368kB
Apr 19 05:11:28 gaming kernel: Node 0 Normal: 63847*4kB (UME) 521*8kB (UM) 0*16kB 0*32kB 0*64kB 0*128kB 0*256kB 0*512kB 0*1024kB 0*2048kB 0*4096kB = 259556kB
Apr 19 05:11:28 gaming kernel: Node 0 hugepages_total=0 hugepages_free=0 hugepages_surp=0 hugepages_size=1048576kB
Apr 19 05:11:28 gaming kernel: Node 0 hugepages_total=0 hugepages_free=0 hugepages_surp=0 hugepages_size=2048kB
Apr 19 05:11:28 gaming kernel: 2312313 total pagecache pages
Apr 19 05:11:28 gaming kernel: 0 pages in swap cache
Apr 19 05:11:28 gaming kernel: Swap cache stats: add 430109, delete 430137, find 31465/51866
Apr 19 05:11:28 gaming kernel: Free swap  = 6922492kB
Apr 19 05:11:28 gaming kernel: Total swap = 8388604kB
Apr 19 05:11:28 gaming kernel: 8371426 pages RAM
Apr 19 05:11:28 gaming kernel: 0 pages HighMem/MovableOnly
Apr 19 05:11:28 gaming kernel: 166089 pages reserved
Apr 19 05:11:28 gaming kernel: 0 pages cma reserved
Apr 19 05:11:28 gaming kernel: [TTM] Buffer eviction failed
Apr 19 05:11:28 gaming kernel: [drm:amdgpu_device_ip_suspend_phase2 [amdgpu]] *ERROR* suspend of IP block <uvd_v6_0> failed -12
Apr 19 05:11:28 gaming kernel: amdgpu: Move buffer fallback to memcpy unavailable
Apr 19 05:11:28 gaming kernel: [TTM] Buffer eviction failed
Apr 19 05:11:28 gaming kernel: ACPI: Preparing to enter system sleep state S3
Apr 19 05:11:28 gaming kernel: PM: Saving platform NVS memory
Apr 19 05:11:28 gaming kernel: Disabling non-boot CPUs ...
Apr 19 05:11:28 gaming kernel: smpboot: CPU 1 is now offline
Apr 19 05:11:28 gaming kernel: smpboot: CPU 2 is now offline
Apr 19 05:11:28 gaming kernel: smpboot: CPU 3 is now offline
Apr 19 05:11:28 gaming kernel: smpboot: CPU 4 is now offline
Apr 19 05:11:28 gaming kernel: smpboot: CPU 5 is now offline
Apr 19 05:11:28 gaming kernel: smpboot: CPU 6 is now offline
Apr 19 05:11:28 gaming kernel: smpboot: CPU 7 is now offline
Apr 19 05:11:28 gaming kernel: smpboot: CPU 8 is now offline
Apr 19 05:11:28 gaming kernel: smpboot: CPU 9 is now offline
Apr 19 05:11:28 gaming kernel: smpboot: CPU 10 is now offline
Apr 19 05:11:28 gaming kernel: smpboot: CPU 11 is now offline
Apr 19 05:11:28 gaming kernel: smpboot: CPU 12 is now offline
Apr 19 05:11:28 gaming kernel: smpboot: CPU 13 is now offline
Apr 19 05:11:28 gaming kernel: smpboot: CPU 14 is now offline
Apr 19 05:11:28 gaming kernel: smpboot: CPU 15 is now offline
Apr 19 05:11:28 gaming kernel: ACPI: Low-level resume complete
Apr 19 05:11:28 gaming kernel: PM: Restoring platform NVS memory
Apr 19 05:11:28 gaming kernel: Enabling non-boot CPUs ...
Apr 19 05:11:28 gaming kernel: x86: Booting SMP configuration:
Apr 19 05:11:28 gaming kernel: smpboot: Booting Node 0 Processor 1 APIC 0x2
Apr 19 05:11:28 gaming kernel: CPU1 is up
Apr 19 05:11:28 gaming kernel: smpboot: Booting Node 0 Processor 2 APIC 0x4
Apr 19 05:11:28 gaming kernel: CPU2 is up
Apr 19 05:11:28 gaming kernel: smpboot: Booting Node 0 Processor 3 APIC 0x6
Apr 19 05:11:28 gaming kernel: CPU3 is up
Apr 19 05:11:28 gaming kernel: smpboot: Booting Node 0 Processor 4 APIC 0x8
Apr 19 05:11:28 gaming kernel: CPU4 is up
Apr 19 05:11:28 gaming kernel: smpboot: Booting Node 0 Processor 5 APIC 0xa
Apr 19 05:11:28 gaming kernel: CPU5 is up
Apr 19 05:11:28 gaming kernel: smpboot: Booting Node 0 Processor 6 APIC 0xc
Apr 19 05:11:28 gaming kernel: CPU6 is up
Apr 19 05:11:28 gaming kernel: smpboot: Booting Node 0 Processor 7 APIC 0xe
Apr 19 05:11:28 gaming kernel: CPU7 is up
Apr 19 05:11:28 gaming kernel: smpboot: Booting Node 0 Processor 8 APIC 0x1
Apr 19 05:11:28 gaming kernel: CPU8 is up
Apr 19 05:11:28 gaming kernel: smpboot: Booting Node 0 Processor 9 APIC 0x3
Apr 19 05:11:28 gaming kernel: CPU9 is up
Apr 19 05:11:28 gaming kernel: smpboot: Booting Node 0 Processor 10 APIC 0x5
Apr 19 05:11:28 gaming kernel: CPU10 is up
Apr 19 05:11:28 gaming kernel: smpboot: Booting Node 0 Processor 11 APIC 0x7
Apr 19 05:11:28 gaming kernel: CPU11 is up
Apr 19 05:11:28 gaming kernel: smpboot: Booting Node 0 Processor 12 APIC 0x9
Apr 19 05:11:28 gaming kernel: CPU12 is up
Apr 19 05:11:28 gaming kernel: smpboot: Booting Node 0 Processor 13 APIC 0xb
Apr 19 05:11:28 gaming kernel: CPU13 is up
Apr 19 05:11:28 gaming kernel: smpboot: Booting Node 0 Processor 14 APIC 0xd
Apr 19 05:11:28 gaming kernel: CPU14 is up
Apr 19 05:11:28 gaming kernel: smpboot: Booting Node 0 Processor 15 APIC 0xf
Apr 19 05:11:28 gaming kernel: CPU15 is up
Apr 19 05:11:28 gaming kernel: ACPI: Waking up from system sleep state S3
Apr 19 05:11:28 gaming kernel: sd 4:0:0:0: [sda] Starting disk
Apr 19 05:11:28 gaming kernel: serial 00:01: activated
Apr 19 05:11:28 gaming kernel: nvme nvme0: Shutdown timeout set to 8 seconds
Apr 19 05:11:28 gaming kernel: nvme nvme0: 16/0/0 default/read/poll queues
Apr 19 05:11:28 gaming kernel: [drm] PCIE GART of 256M enabled (table at 0x000000F400000000).
Apr 19 05:11:28 gaming kernel: ata2: SATA link down (SStatus 4 SControl 300)
Apr 19 05:11:28 gaming kernel: ata6: SATA link down (SStatus 4 SControl 300)
Apr 19 05:11:28 gaming kernel: ata1: SATA link down (SStatus 4 SControl 300)
Apr 19 05:11:28 gaming kernel: ata4: SATA link down (SStatus 4 SControl 300)
Apr 19 05:11:28 gaming kernel: ata5: SATA link up 6.0 Gbps (SStatus 133 SControl 300)
Apr 19 05:11:28 gaming kernel: ata3: SATA link down (SStatus 4 SControl 300)
Apr 19 05:11:28 gaming kernel: ata5.00: supports DRM functions and may not be fully accessible
Apr 19 05:11:28 gaming kernel: ata5.00: disabling queued TRIM support
Apr 19 05:11:28 gaming kernel: ata5.00: supports DRM functions and may not be fully accessible
Apr 19 05:11:28 gaming kernel: ata5.00: disabling queued TRIM support
Apr 19 05:11:28 gaming kernel: ata5.00: configured for UDMA/133
Apr 19 05:11:28 gaming kernel: amdgpu 0000:01:00.0: [drm:amdgpu_ring_test_helper [amdgpu]] *ERROR* ring gfx test failed (-110)
Apr 19 05:11:28 gaming kernel: [drm:amdgpu_device_ip_resume_phase2 [amdgpu]] *ERROR* resume of IP block <gfx_v8_0> failed -110
Apr 19 05:11:28 gaming kernel: amdgpu 0000:01:00.0: amdgpu: amdgpu_device_ip_resume failed (-110).
Apr 19 05:11:28 gaming kernel: PM: dpm_run_callback(): pci_pm_resume+0x0/0xe0 returns -110
Apr 19 05:11:28 gaming kernel: PM: Device 0000:01:00.0 failed to resume async: error -110
Apr 19 05:11:28 gaming kernel: acpi LNXPOWER:04: Turning OFF
Apr 19 05:11:28 gaming kernel: acpi LNXPOWER:00: Turning OFF
Apr 19 05:11:28 gaming kernel: OOM killer enabled.
Apr 19 05:11:28 gaming kernel: Restarting tasks ... done.
Apr 19 05:11:28 gaming kernel: pwc: Logitech QuickCam 4000 Pro USB webcam detected.
Apr 19 05:11:28 gaming kernel: PM: suspend exit
Apr 19 05:11:28 gaming kernel: pwc: Registered as video0.
Apr 19 05:11:28 gaming kernel: input: PWC snapshot button as /devices/pci0000:00/0000:00:14.0/usb1/1-1/input/input29
Apr 19 05:11:28 gaming kernel: amdgpu 0000:01:00.0: amdgpu: couldn't schedule ib on ring <gfx>
Apr 19 05:11:28 gaming kernel: [drm:amdgpu_job_run [amdgpu]] *ERROR* Error scheduling IBs (-22)
Apr 19 05:11:28 gaming kernel: amdgpu 0000:01:00.0: amdgpu: couldn't schedule ib on ring <gfx>
Apr 19 05:11:28 gaming kernel: [drm:amdgpu_job_run [amdgpu]] *ERROR* Error scheduling IBs (-22)
Apr 19 05:11:28 gaming kernel: amdgpu 0000:01:00.0: amdgpu: couldn't schedule ib on ring <gfx>
Apr 19 05:11:28 gaming kernel: [drm:amdgpu_job_run [amdgpu]] *ERROR* Error scheduling IBs (-22)
Apr 19 05:11:28 gaming kernel: amdgpu 0000:01:00.0: amdgpu: couldn't schedule ib on ring <gfx>
Apr 19 05:11:28 gaming kernel: [drm:amdgpu_job_run [amdgpu]] *ERROR* Error scheduling IBs (-22)
Apr 19 05:11:28 gaming kernel: amdgpu 0000:01:00.0: amdgpu: couldn't schedule ib on ring <gfx>
Apr 19 05:11:28 gaming kernel: [drm:amdgpu_job_run [amdgpu]] *ERROR* Error scheduling IBs (-22)
Apr 19 05:11:28 gaming systemd[1]: systemd-timesyncd.service: Watchdog timeout (limit 3min)!
Apr 19 05:11:28 gaming systemd[1]: systemd-timesyncd.service: Killing process 738 (systemd-timesyn) with signal SIGABRT.
Apr 19 05:11:28 gaming systemd[1]: NetworkManager-dispatcher.service: Succeeded.
Apr 19 05:11:28 gaming systemd[1]: post-resume.service: Succeeded.
Apr 19 05:11:28 gaming systemd[1]: Finished Post-Resume Actions.
Apr 19 05:11:28 gaming systemd[1]: Reached target Post-Resume Actions.
Apr 19 05:11:28 gaming systemd[1]: Stopped target Post-Resume Actions.
Apr 19 05:11:28 gaming systemd[1]: Created slice system-systemd\x2dcoredump.slice.
Apr 19 05:11:28 gaming systemd[1]: Started Process Core Dump (PID 54095/UID 0).
Apr 19 05:11:28 gaming kernel: Generic FE-GE Realtek PHY r8169-400:00: attached PHY driver [Generic FE-GE Realtek PHY] (mii_bus:phy_addr=r8169-400:00, irq=IGNORE)
Apr 19 05:11:28 gaming systemd-coredump[54099]: Cannot resolve systemd-coredump user. Proceeding to dump core as root: No such process
Apr 19 05:11:28 gaming systemd-coredump[54099]: Process 659 (systemd-journal) of user 0 dumped core.
Apr 19 05:11:28 gaming systemd-coredump[54099]: Coredump diverted to /var/lib/systemd/coredump/core.systemd-journal.0.1e6a082bcf304df4b065e4ccc9cfa93b.659.1618801888000000.lz4
Apr 19 05:11:28 gaming systemd[1]: systemd-journald.service: Main process exited, code=dumped, status=6/ABRT
Apr 19 05:11:28 gaming systemd[1]: systemd-journald.service: Failed with result 'watchdog'.
Apr 19 05:11:28 gaming systemd[1]: systemd-timesyncd.service: Main process exited, code=dumped, status=6/ABRT
Apr 19 05:11:28 gaming systemd[1]: systemd-timesyncd.service: Failed with result 'watchdog'.
Apr 19 05:11:28 gaming systemd[1]: systemd-timesyncd.service: Consumed 84ms CPU time, received 3.2K IP traffic, sent 5.4K IP traffic.
Apr 19 05:11:28 gaming systemd[1]: systemd-coredump@0-54095-0.service: Succeeded.
Apr 19 05:11:28 gaming systemd[1]: systemd-journald.service: Scheduled restart job, restart counter is at 1.
Apr 19 05:11:28 gaming systemd[1]: systemd-timesyncd.service: Scheduled restart job, restart counter is at 1.
Apr 19 05:11:28 gaming systemd[1]: Stopping Flush Journal to Persistent Storage...
Apr 19 05:11:28 gaming systemd[1]: Stopped Network Time Synchronization.
Apr 19 05:11:28 gaming systemd[1]: systemd-timesyncd.service: Consumed 84ms CPU time, received 3.2K IP traffic, sent 5.4K IP traffic.
Apr 19 05:11:28 gaming systemd[1]: Starting Network Time Synchronization...
Apr 19 05:11:28 gaming systemd[1]: systemd-journal-flush.service: Succeeded.
Apr 19 05:11:28 gaming systemd[1]: Stopped Flush Journal to Persistent Storage.
Apr 19 05:11:28 gaming systemd[1]: Stopped Journal Service.
Apr 19 05:11:28 gaming systemd[1]: Starting Journal Service...
Apr 19 05:11:28 gaming kernel: r8169 0000:04:00.0 enp4s0: Link is Down
Apr 19 05:11:28 gaming systemd[1]: Started Network Time Synchronization.
Apr 19 05:11:28 gaming systemd-journald[54138]: Journal started
Apr 19 05:11:28 gaming systemd-journald[54138]: System Journal (/var/log/journal/7adea793c51646eb9781f0a4f62322d6) is 3.2G, max 4.0G, 791.5M free.
Apr 19 05:11:27 gaming systemd-sleep[53955]: System resumed.
Apr 19 05:11:28 gaming audit: BPF prog-id=292 op=UNLOAD
Apr 19 05:11:28 gaming audit: BPF prog-id=291 op=UNLOAD
Apr 19 05:11:27 gaming rtkit-daemon[1713]: The canary thread is apparently starving. Taking action.
Apr 19 05:11:28 gaming audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-journald comm="systemd" exe="/nix/store/ixpwj1cxl4rp2qbyn0s2h4k5zj731q7c-systemd-247.6/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 19 05:11:27 gaming rtkit-daemon[1713]: Demoting known real-time threads.
Apr 19 05:11:28 gaming kernel: kauditd_printk_skb: 62 callbacks suppressed
Apr 19 05:11:28 gaming kernel: audit: type=1334 audit(1618801888.723:73): prog-id=292 op=UNLOAD
Apr 19 05:11:28 gaming kernel: audit: type=1334 audit(1618801888.723:74): prog-id=291 op=UNLOAD
Apr 19 05:11:28 gaming systemd[1]: Started Journal Service.
Apr 19 05:11:28 gaming kernel: audit: type=1130 audit(1618801888.724:75): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-journald comm="systemd" exe="/nix/store/ixpwj1cxl4rp2qbyn0s2h4k5zj731q7c-systemd-247.6/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 19 05:11:28 gaming kernel: audit: type=1334 audit(1618801888.725:76): prog-id=313 op=LOAD
Apr 19 05:11:28 gaming kernel: audit: type=1334 audit(1618801888.725:77): prog-id=314 op=LOAD
Apr 19 05:11:28 gaming audit: BPF prog-id=313 op=LOAD
Apr 19 05:11:28 gaming audit: BPF prog-id=314 op=LOAD
Apr 19 05:11:28 gaming kernel: audit: type=1334 audit(1618801888.726:78): prog-id=294 op=UNLOAD
Apr 19 05:11:28 gaming kernel: audit: type=1334 audit(1618801888.726:79): prog-id=293 op=UNLOAD
Apr 19 05:11:28 gaming audit: BPF prog-id=294 op=UNLOAD
Apr 19 05:11:28 gaming systemd-journald[54138]: System Journal (/var/log/journal/7adea793c51646eb9781f0a4f62322d6) is 3.2G, max 4.0G, 783.5M free.
Apr 19 05:11:28 gaming audit: BPF prog-id=293 op=UNLOAD
Apr 19 05:11:27 gaming systemd[1]: systemd-suspend.service: Succeeded.
Apr 19 05:11:27 gaming rtkit-daemon[1713]: Successfully demoted thread 44537 of process 43452.
Apr 19 05:11:27 gaming systemd[1]: Finished Suspend.
Apr 19 05:11:27 gaming rtkit-daemon[1713]: Successfully demoted thread 44523 of process 43509.
Apr 19 05:11:28 gaming systemd[1]: Stopped target Sleep.
Apr 19 05:11:27 gaming rtkit-daemon[1713]: Successfully demoted thread 44471 of process 43430.
Apr 19 05:11:28 gaming systemd[1]: Reached target Suspend.
Apr 19 05:11:27 gaming rtkit-daemon[1713]: Successfully demoted thread 44456 of process 43379.
Apr 19 05:11:28 gaming audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-journal-flush comm="systemd" exe="/nix/store/ixpwj1cxl4rp2qbyn0s2h4k5zj731q7c-systemd-247.6/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 19 05:11:28 gaming kernel: audit: type=1130 audit(1618801888.771:80): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-journal-flush comm="systemd" exe="/nix/store/ixpwj1cxl4rp2qbyn0s2h4k5zj731q7c-systemd-247.6/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 19 05:11:28 gaming systemd-logind[807]: Operation 'sleep' finished.
Apr 19 05:11:28 gaming audit: BPF prog-id=306 op=UNLOAD
Apr 19 05:11:28 gaming audit: BPF prog-id=305 op=UNLOAD
Apr 19 05:11:27 gaming rtkit-daemon[1713]: Successfully demoted thread 44429 of process 43383.
Apr 19 05:11:28 gaming systemd[1]: Starting Post-Resume Actions...
Apr 19 05:11:27 gaming rtkit-daemon[1713]: Successfully demoted thread 44415 of process 43320.
Apr 19 05:11:27 gaming rtkit-daemon[1713]: Demoted 8 threads.
Apr 19 05:11:27 gaming bluetoothd[1119]: Controller resume with wake event 0x0
Apr 19 05:11:28 gaming kernel: audit: type=1334 audit(1618801888.772:81): prog-id=306 op=UNLOAD
Apr 19 05:11:28 gaming kernel: audit: type=1334 audit(1618801888.772:82): prog-id=305 op=UNLOAD
Apr 19 05:11:28 gaming ModemManager[2134]: <info>  [sleep-monitor] system is resuming
Apr 19 05:11:28 gaming systemd[1]: Stopped target Suspend.
Apr 19 05:11:28 gaming systemd[1]: systemd-journald.service: Watchdog timeout (limit 3min)!
Apr 19 05:11:28 gaming systemd[1]: systemd-journald.service: Killing process 659 (systemd-journal) with signal SIGABRT.
Apr 19 05:11:28 gaming systemd-coredump[54098]: Cannot resolve systemd-coredump user. Proceeding to dump core as root: No such process
Apr 19 05:11:28 gaming systemd-coredump[54098]: Process 738 (systemd-timesyn) of user 154 dumped core.
Apr 19 05:11:28 gaming systemd[1]: Starting Flush Journal to Persistent Storage...
Apr 19 05:11:28 gaming systemd[1]: Finished Flush Journal to Persistent Storage.
Apr 19 05:11:28 gaming audit: BPF prog-id=302 op=UNLOAD
Apr 19 05:11:28 gaming audit: BPF prog-id=301 op=UNLOAD
Apr 19 05:11:28 gaming audit: BPF prog-id=300 op=UNLOAD
Apr 19 05:11:30 gaming ModemManager[2134]: <info>  [base-manager] couldn't check support for device '/sys/devices/pci0000:00/0000:00:1c.2/0000:04:00.0': not supported by any plugin
Apr 19 05:11:31 gaming kernel: r8169 0000:04:00.0 enp4s0: Link is Up - 1Gbps/Full - flow control rx/tx
Apr 19 05:11:31 gaming kernel: IPv6: ADDRCONF(NETDEV_CHANGE): enp4s0: link becomes ready
Apr 19 05:11:31 gaming avahi-daemon[771]: Joining mDNS multicast group on interface enp4s0.IPv6 with address fe80::b73d:dce7:648e:9c84.
Apr 19 05:11:31 gaming avahi-daemon[771]: New relevant interface enp4s0.IPv6 for mDNS.
Apr 19 05:11:31 gaming avahi-daemon[771]: Registering new address record for fe80::b73d:dce7:648e:9c84 on enp4s0.*.
Apr 19 05:11:34 gaming avahi-daemon[771]: Joining mDNS multicast group on interface enp4s0.IPv4 with address 10.0.4.12.
Apr 19 05:11:34 gaming avahi-daemon[771]: New relevant interface enp4s0.IPv4 for mDNS.
Apr 19 05:11:34 gaming avahi-daemon[771]: Registering new address record for 10.0.4.12 on enp4s0.IPv4.
Apr 19 05:11:34 gaming dbus-daemon[772]: [system] Activating via systemd: service name='org.freedesktop.nm_dispatcher' unit='dbus-org.freedesktop.nm-dispatcher.service' requested by ':1.6' (uid=0 pid=773 comm="/nix/store/5xmawzdfqv584kl5xhr9pbh9cdq5mawk-networ" label="kernel")
Apr 19 05:11:34 gaming audit: BPF prog-id=285 op=UNLOAD
Apr 19 05:11:34 gaming audit: BPF prog-id=286 op=UNLOAD
Apr 19 05:11:34 gaming audit: BPF prog-id=315 op=LOAD
Apr 19 05:11:34 gaming audit: BPF prog-id=316 op=LOAD
Apr 19 05:11:34 gaming kernel: kauditd_printk_skb: 3 callbacks suppressed
Apr 19 05:11:34 gaming kernel: audit: type=1334 audit(1618801894.903:86): prog-id=285 op=UNLOAD
Apr 19 05:11:34 gaming kernel: audit: type=1334 audit(1618801894.903:87): prog-id=286 op=UNLOAD
Apr 19 05:11:34 gaming kernel: audit: type=1334 audit(1618801894.903:88): prog-id=315 op=LOAD
Apr 19 05:11:34 gaming kernel: audit: type=1334 audit(1618801894.903:89): prog-id=316 op=LOAD
Apr 19 05:11:34 gaming systemd[1]: Starting Network Manager Script Dispatcher Service...
Apr 19 05:11:34 gaming dbus-daemon[772]: [system] Successfully activated service 'org.freedesktop.nm_dispatcher'
Apr 19 05:11:34 gaming systemd[1]: Started Network Manager Script Dispatcher Service.
Apr 19 05:11:34 gaming audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=NetworkManager-dispatcher comm="systemd" exe="/nix/store/ixpwj1cxl4rp2qbyn0s2h4k5zj731q7c-systemd-247.6/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 19 05:11:34 gaming kernel: audit: type=1130 audit(1618801894.931:90): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=NetworkManager-dispatcher comm="systemd" exe="/nix/store/ixpwj1cxl4rp2qbyn0s2h4k5zj731q7c-systemd-247.6/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 19 05:11:34 gaming dnsmasq[1352]: reading /etc/resolv.conf
Apr 19 05:11:34 gaming dnsmasq[1352]: using nameserver 127.0.0.53#53
Apr 19 05:11:34 gaming dnsmasq[1352]: reading /etc/resolv.conf
Apr 19 05:11:34 gaming dnsmasq[1352]: using nameserver 127.0.0.53#53
Apr 19 05:11:34 gaming .gsd-sharing-wr[1865]: Failed to StopUnit service: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit gnome-user-share-webdav.service not loaded.
Apr 19 05:11:34 gaming dnsmasq[1352]: reading /etc/resolv.conf
Apr 19 05:11:34 gaming dnsmasq[1352]: using nameserver 127.0.0.53#53
Apr 19 05:11:34 gaming .gsd-sharing-wr[1865]: Failed to StopUnit service: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit gnome-remote-desktop.service not loaded.
Apr 19 05:11:34 gaming .gsd-sharing-wr[1865]: Failed to StopUnit service: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit vino-server.service not loaded.
Apr 19 05:11:34 gaming dnsmasq[1352]: reading /etc/resolv.conf
Apr 19 05:11:34 gaming dnsmasq[1352]: using nameserver 127.0.0.53#53
Apr 19 05:11:34 gaming dnsmasq[1352]: reading /etc/resolv.conf
Apr 19 05:11:34 gaming dnsmasq[1352]: using nameserver 127.0.0.53#53
Apr 19 05:11:38 gaming kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* ring sdma0 timeout, signaled seq=174922, emitted seq=174924
Apr 19 05:11:38 gaming kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* Process information: process  pid 0 thread  pid 0
Apr 19 05:11:38 gaming kernel: amdgpu 0000:01:00.0: amdgpu: GPU reset begin!
Apr 19 05:11:38 gaming kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* ring sdma1 timeout, signaled seq=160442, emitted seq=160444
Apr 19 05:11:38 gaming kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* Process information: process  pid 0 thread  pid 0
Apr 19 05:11:38 gaming kernel: amdgpu 0000:01:00.0: amdgpu: GPU reset begin!
Apr 19 05:11:38 gaming kernel: amdgpu 0000:01:00.0: amdgpu: Bailing on TDR for s_job:272b9, as another already in progress
Apr 19 05:11:44 gaming systemd[1]: NetworkManager-dispatcher.service: Succeeded.
Apr 19 05:11:44 gaming audit[1]: SERVICE_STOP pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=NetworkManager-dispatcher comm="systemd" exe="/nix/store/ixpwj1cxl4rp2qbyn0s2h4k5zj731q7c-systemd-247.6/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 19 05:11:44 gaming kernel: audit: type=1131 audit(1618801904.850:91): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=NetworkManager-dispatcher comm="systemd" exe="/nix/store/ixpwj1cxl4rp2qbyn0s2h4k5zj731q7c-systemd-247.6/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 19 05:11:48 gaming kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* ring sdma1 timeout, signaled seq=160442, emitted seq=160444
Apr 19 05:11:48 gaming kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* Process information: process  pid 0 thread  pid 0
Apr 19 05:11:48 gaming kernel: amdgpu 0000:01:00.0: amdgpu: GPU reset begin!
Apr 19 05:11:48 gaming kernel: amdgpu 0000:01:00.0: amdgpu: Bailing on TDR for s_job:272ba, as another already in progress
Apr 19 05:11:53 gaming .wingpanel-wrap[2014]: BackgroundManager.vala:102: Restoring last focused window failed: Timeout was reached
Apr 19 05:11:56 gaming kernel: BUG: unable to handle page fault for address: ffff9c18e641a000
Apr 19 05:11:56 gaming kernel: #PF: supervisor write access in kernel mode
```
  Another kernel issue from another try:
```
Apr 19 07:27:28 gaming kernel: ACPI: Waking up from system sleep state S3
Apr 19 07:27:28 gaming kernel: sd 4:0:0:0: [sda] Starting disk
Apr 19 07:27:28 gaming kernel: serial 00:01: activated
Apr 19 07:27:28 gaming kernel: nvme nvme0: Shutdown timeout set to 8 seconds
Apr 19 07:27:28 gaming kernel: nvme nvme0: 16/0/0 default/read/poll queues
Apr 19 07:27:28 gaming kernel: [drm] PCIE GART of 256M enabled (table at 0x000000F400000000).
Apr 19 07:27:28 gaming kernel: ata1: SATA link down (SStatus 4 SControl 300)
Apr 19 07:27:28 gaming kernel: ata5: SATA link up 6.0 Gbps (SStatus 133 SControl 300)
Apr 19 07:27:28 gaming kernel: ata4: SATA link down (SStatus 4 SControl 300)
Apr 19 07:27:28 gaming kernel: ata6: SATA link down (SStatus 4 SControl 300)
Apr 19 07:27:28 gaming kernel: ata3: SATA link down (SStatus 4 SControl 300)
Apr 19 07:27:28 gaming kernel: ata2: SATA link down (SStatus 4 SControl 300)
Apr 19 07:27:28 gaming kernel: ata5.00: supports DRM functions and may not be fully accessible
Apr 19 07:27:28 gaming kernel: ata5.00: disabling queued TRIM support
Apr 19 07:27:28 gaming kernel: ata5.00: supports DRM functions and may not be fully accessible
Apr 19 07:27:28 gaming kernel: ata5.00: disabling queued TRIM support
Apr 19 07:27:28 gaming kernel: ata5.00: configured for UDMA/133
Apr 19 07:27:28 gaming kernel: amdgpu 0000:01:00.0: [drm:amdgpu_ring_test_helper [amdgpu]] *ERROR* ring gfx test failed (-110)
Apr 19 07:27:28 gaming kernel: [drm:amdgpu_device_ip_resume_phase2 [amdgpu]] *ERROR* resume of IP block <gfx_v8_0> failed -110
Apr 19 07:27:28 gaming kernel: amdgpu 0000:01:00.0: amdgpu: amdgpu_device_ip_resume failed (-110).
Apr 19 07:27:28 gaming kernel: PM: dpm_run_callback(): pci_pm_resume+0x0/0xe0 returns -110
Apr 19 07:27:28 gaming kernel: PM: Device 0000:01:00.0 failed to resume async: error -110
Apr 19 07:27:28 gaming kernel: acpi LNXPOWER:04: Turning OFF
Apr 19 07:27:28 gaming kernel: acpi LNXPOWER:00: Turning OFF
Apr 19 07:27:28 gaming kernel: OOM killer enabled.
Apr 19 07:27:28 gaming kernel: Restarting tasks ... 
Apr 19 07:27:28 gaming kernel: pwc: Logitech QuickCam 4000 Pro USB webcam detected.
Apr 19 07:27:28 gaming kernel: done.
Apr 19 07:27:28 gaming kernel: PM: suspend exit
Apr 19 07:27:28 gaming kernel: pwc: Registered as video0.
Apr 19 07:27:28 gaming kernel: input: PWC snapshot button as /devices/pci0000:00/0000:00:14.0/usb1/1-1/input/input29
Apr 19 07:27:28 gaming systemd[1]: systemd-udevd.service: Watchdog timeout (limit 3min)!
Apr 19 07:27:28 gaming systemd[1]: systemd-udevd.service: Killing process 699 (systemd-udevd) with signal SIGABRT.
Apr 19 07:27:28 gaming systemd[1]: systemd-logind.service: Watchdog timeout (limit 3min)!
Apr 19 07:27:28 gaming systemd[1]: systemd-logind.service: Killing process 835 (systemd-logind) with signal SIGABRT.
Apr 19 07:27:28 gaming systemd[1]: systemd-resolved.service: Watchdog timeout (limit 3min)!
Apr 19 07:27:28 gaming systemd[1]: systemd-resolved.service: Killing process 762 (systemd-resolve) with signal SIGABRT.
Apr 19 07:27:28 gaming systemd[1]: Started Process Core Dump (PID 12242/UID 0).
Apr 19 07:27:28 gaming systemd[1]: Started Process Core Dump (PID 12244/UID 0).
Apr 19 07:27:28 gaming systemd[1]: NetworkManager-dispatcher.service: Succeeded.
Apr 19 07:27:28 gaming systemd[1]: Started Process Core Dump (PID 12246/UID 0).
Apr 19 07:27:28 gaming systemd[1]: systemd-suspend.service: Succeeded.
Apr 19 07:27:28 gaming systemd[1]: Finished Suspend.
Apr 19 07:27:28 gaming systemd[1]: Stopped target Sleep.
Apr 19 07:27:28 gaming systemd[1]: Reached target Suspend.
Apr 19 07:27:28 gaming systemd[1]: Starting Post-Resume Actions...
Apr 19 07:27:28 gaming systemd[1]: Stopped target Suspend.
Apr 19 07:27:28 gaming systemd[1]: post-resume.service: Succeeded.
Apr 19 07:27:28 gaming systemd[1]: Finished Post-Resume Actions.
Apr 19 07:27:28 gaming systemd[1]: Reached target Post-Resume Actions.
Apr 19 07:27:28 gaming systemd[1]: Stopped target Post-Resume Actions.
Apr 19 07:27:28 gaming systemd[1]: Started Process Core Dump (PID 12253/UID 0).
Apr 19 07:27:28 gaming kernel: amdgpu: Move buffer fallback to memcpy unavailable
Apr 19 07:27:28 gaming kernel: [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to process the buffer list -19!
Apr 19 07:27:28 gaming systemd[1]: Started Process Core Dump (PID 12310/UID 0).
Apr 19 07:27:28 gaming systemd[1]: syncthing.service: Succeeded.
Apr 19 07:27:28 gaming systemd[1]: syncthing.service: Consumed 3.743s CPU time, received 217.0K IP traffic, sent 136.6K IP traffic.
Apr 19 07:27:28 gaming kernel: amdgpu: Move buffer fallback to memcpy unavailable
Apr 19 07:27:28 gaming kernel: [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to process the buffer list -19!
Apr 19 07:27:28 gaming systemd[1]: syncthing.service: Scheduled restart job, restart counter is at 5.
Apr 19 07:27:28 gaming systemd[1]: Stopped Syncthing service.
Apr 19 07:27:28 gaming systemd[1]: syncthing.service: Consumed 3.743s CPU time, received 217.0K IP traffic, sent 136.6K IP traffic.
Apr 19 07:27:28 gaming systemd[1]: Started Syncthing service.
Apr 19 07:27:28 gaming kernel: amdgpu: Move buffer fallback to memcpy unavailable
Apr 19 07:27:28 gaming kernel: [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to process the buffer list -19!
Apr 19 07:27:28 gaming systemd[1]: systemd-coredump@1-12242-0.service: Succeeded.
Apr 19 07:27:28 gaming systemd[1]: systemd-udevd.service: Main process exited, code=dumped, status=6/ABRT
Apr 19 07:27:28 gaming systemd[1]: systemd-udevd.service: Failed with result 'watchdog'.
Apr 19 07:27:28 gaming systemd[1]: systemd-udevd.service: Consumed 3.005s CPU time, no IP traffic.
Apr 19 07:27:28 gaming systemd[1]: systemd-udevd.service: Scheduled restart job, restart counter is at 1.
Apr 19 07:27:28 gaming systemd[1]: Stopped Rule-based Manager for Device Events and Files.
Apr 19 07:27:28 gaming systemd[1]: systemd-udevd.service: Consumed 3.005s CPU time, no IP traffic.
Apr 19 07:27:28 gaming systemd[1]: Starting Rule-based Manager for Device Events and Files...
Apr 19 07:27:28 gaming systemd[1]: systemd-resolved.service: Main process exited, code=dumped, status=6/ABRT
Apr 19 07:27:28 gaming systemd[1]: systemd-resolved.service: Failed with result 'watchdog'.
Apr 19 07:27:28 gaming systemd[1]: systemd-resolved.service: Consumed 3.114s CPU time, received 447.2K IP traffic, sent 280.8K IP traffic.
Apr 19 07:27:28 gaming systemd[1]: systemd-coredump@2-12244-0.service: Succeeded.
Apr 19 07:27:28 gaming systemd[1]: systemd-resolved.service: Scheduled restart job, restart counter is at 1.
Apr 19 07:27:28 gaming systemd[1]: Stopped Network Name Resolution.
Apr 19 07:27:28 gaming systemd[1]: systemd-resolved.service: Consumed 3.114s CPU time, received 447.2K IP traffic, sent 280.8K IP traffic.
Apr 19 07:27:28 gaming systemd[1]: Starting Network Name Resolution...
Apr 19 07:27:28 gaming systemd[1]: systemd-coredump@3-12246-0.service: Succeeded.
Apr 19 07:27:28 gaming systemd[1]: systemd-logind.service: Main process exited, code=dumped, status=6/ABRT
Apr 19 07:27:28 gaming systemd[1]: systemd-logind.service: Failed with result 'watchdog'.
Apr 19 07:27:28 gaming systemd[1]: systemd-logind.service: Scheduled restart job, restart counter is at 1.

...
Apr 19 07:27:21 gaming systemd[1]: systemd-timesyncd.service: Watchdog timeout (limit 3min)!
Apr 19 07:27:28 gaming audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-journald comm="systemd" exe="/nix/store/ixpwj1cxl4rp2qbyn0s2h4k5zj731q7c-systemd-247.6/lib/systemd/systemd" hostname=? ad>
Apr 19 07:27:28 gaming io.elementary.wingpanel.desktop[10992]: [10992:11013:0419/072728.030837:ERROR:connection_factory_impl.cc(428)] Failed to connect to MCS endpoint with error -106
Apr 19 07:27:28 gaming systemd[1]: Started Journal Service.
Apr 19 07:27:28 gaming kernel: audit: type=1130 audit(1618810048.677:75): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-journald comm="systemd" exe="/nix/store/ixpwj1cxl4rp2qbyn0s2h4k5zj731q7c-systemd-247.6/lib/sys>
Apr 19 07:27:28 gaming kernel: audit: type=1334 audit(1618810048.678:76): prog-id=356 op=LOAD
Apr 19 07:27:28 gaming kernel: audit: type=1334 audit(1618810048.678:77): prog-id=357 op=LOAD
Apr 19 07:27:28 gaming audit: BPF prog-id=356 op=LOAD
Apr 19 07:27:28 gaming systemd-journald[12424]: System Journal (/var/log/journal/7adea793c51646eb9781f0a4f62322d6) is 3.2G, max 4.0G, 759.5M free.
Apr 19 07:27:28 gaming audit: BPF prog-id=357 op=LOAD
Apr 19 07:27:28 gaming gala.desktop[1993]: amdgpu: The CS has been rejected, see dmesg for more information (-19).
Apr 19 07:27:28 gaming kernel: audit: type=1130 audit(1618810048.772:78): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-journal-flush comm="systemd" exe="/nix/store/ixpwj1cxl4rp2qbyn0s2h4k5zj731q7c-systemd-247.6/li>
Apr 19 07:27:28 gaming audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-journal-flush comm="systemd" exe="/nix/store/ixpwj1cxl4rp2qbyn0s2h4k5zj731q7c-systemd-247.6/lib/systemd/systemd" hostname>
Apr 19 07:27:19 gaming rtkit-daemon[1742]: The canary thread is apparently starving. Taking action.
Apr 19 07:27:21 gaming systemd[1]: systemd-timesyncd.service: Killing process 763 (systemd-timesyn) with signal SIGABRT.
Apr 19 07:27:19 gaming rtkit-daemon[1742]: Demoting known real-time threads.
Apr 19 07:27:21 gaming systemd[1]: systemd-machined.service: Watchdog timeout (limit 3min)!
Apr 19 07:27:19 gaming rtkit-daemon[1742]: Successfully demoted thread 9701 of process 1997.
Apr 19 07:27:21 gaming systemd[1]: systemd-machined.service: Killing process 812 (systemd-machine) with signal SIGABRT.
Apr 19 07:27:19 gaming rtkit-daemon[1742]: Demoted 1 threads.
Apr 19 07:27:21 gaming systemd[1]: systemd-journald.service: Watchdog timeout (limit 3min)!
Apr 19 07:27:21 gaming bluetoothd[949]: Controller resume with wake event 0x0
Apr 19 07:27:21 gaming systemd[1]: systemd-journald.service: Killing process 689 (systemd-journal) with signal SIGABRT.
Apr 19 07:27:28 gaming dnsmasq[1374]: reading /etc/resolv.conf
Apr 19 07:27:23 gaming systemd-sleep[12178]: System resumed.
Apr 19 07:27:28 gaming dnsmasq[1374]: using nameserver 127.0.0.53#53
Apr 19 07:27:26 gaming systemd-coredump[12243]: Cannot resolve systemd-coredump user. Proceeding to dump core as root: No such process
Apr 19 07:27:28 gaming dnsmasq[1374]: reading /etc/resolv.conf
Apr 19 07:27:26 gaming systemd-coredump[12243]: Process 699 (systemd-udevd) of user 0 dumped core.
Apr 19 07:27:28 gaming kernel: audit: type=1334 audit(1618810048.855:79): prog-id=325 op=UNLOAD
Apr 19 07:27:28 gaming kernel: audit: type=1334 audit(1618810048.855:80): prog-id=324 op=UNLOAD
Apr 19 07:27:28 gaming kernel: audit: type=1334 audit(1618810048.855:81): prog-id=312 op=UNLOAD
Apr 19 07:27:28 gaming kernel: audit: type=1334 audit(1618810048.855:82): prog-id=311 op=UNLOAD
Apr 19 07:27:28 gaming audit: BPF prog-id=325 op=UNLOAD
Apr 19 07:27:28 gaming audit: BPF prog-id=324 op=UNLOAD
Apr 19 07:27:28 gaming audit: BPF prog-id=312 op=UNLOAD
Apr 19 07:27:28 gaming audit: BPF prog-id=311 op=UNLOAD
Apr 19 07:27:28 gaming dnsmasq[1374]: using nameserver 127.0.0.53#53
Apr 19 07:27:28 gaming systemd-coredump[12245]: Cannot resolve systemd-coredump user. Proceeding to dump core as root: No such process
Apr 19 07:27:28 gaming dnsmasq[1374]: reading /etc/resolv.conf
Apr 19 07:27:28 gaming systemd-coredump[12245]: Process 762 (systemd-resolve) of user 153 dumped core.
Apr 19 07:27:28 gaming dnsmasq[1374]: using nameserver 127.0.0.53#53
Apr 19 07:27:28 gaming syncthing[12355]: [start] 07:27:28 INFO: syncthing v1.15.1 "Fermium Flea" (go1.16.3 linux-amd64) nix@nix 1980-01-01 00:00:00 UTC [noupgrade, stnoupgrade]
Apr 19 07:27:28 gaming syncthing[12355]: [KS27C] 07:27:28 INFO: My ID: KS27CBC-KA4S6IO-OUA7JLD-TZRAWTF-UF3BX2U-5XDULWN-TIB3UNQ-BHCPNAR
Apr 19 07:27:28 gaming systemd-coredump[12247]: Cannot resolve systemd-coredump user. Proceeding to dump core as root: No such process
Apr 19 07:27:28 gaming dnsmasq[1374]: reading /etc/resolv.conf
Apr 19 07:27:28 gaming systemd-coredump[12247]: Process 835 (systemd-logind) of user 0 dumped core.
Apr 19 07:27:28 gaming dnsmasq[1374]: using nameserver 127.0.0.53#53
Apr 19 07:27:28 gaming systemd-coredump[12254]: Cannot resolve systemd-coredump user. Proceeding to dump core as root: No such process
Apr 19 07:27:28 gaming dnsmasq[1374]: reading /etc/resolv.conf
Apr 19 07:27:28 gaming systemd-coredump[12254]: Process 812 (systemd-machine) of user 0 dumped core.
Apr 19 07:27:28 gaming dnsmasq[1374]: using nameserver 127.0.0.53#53
Apr 19 07:27:28 gaming audit: BPF prog-id=349 op=UNLOAD
Apr 19 07:27:28 gaming audit: BPF prog-id=348 op=UNLOAD
Apr 19 07:27:28 gaming systemd-coredump[12318]: Cannot resolve systemd-coredump user. Proceeding to dump core as root: No such process
Apr 19 07:27:28 gaming systemd-coredump[12318]: Process 763 (systemd-timesyn) of user 154 dumped core.
Apr 19 07:27:28 gaming systemd-logind[12412]: New seat seat0.
Apr 19 07:27:28 gaming audit: BPF prog-id=317 op=UNLOAD
Apr 19 07:27:28 gaming audit: BPF prog-id=316 op=UNLOAD
Apr 19 07:27:28 gaming audit: BPF prog-id=315 op=UNLOAD
...
Apr 19 07:27:34 gaming kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* ring sdma0 timeout, signaled seq=84082, emitted seq=84084
Apr 19 07:27:34 gaming kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* Process information: process  pid 0 thread  pid 0
Apr 19 07:27:34 gaming kernel: amdgpu 0000:01:00.0: amdgpu: GPU reset begin!
Apr 19 07:27:34 gaming kernel: BUG: kernel NULL pointer dereference, address: 0000000000000028
Apr 19 07:27:34 gaming kernel: #PF: supervisor read access in kernel mode
Apr 19 07:27:34 gaming kernel: #PF: error_code(0x0000) - not-present page
Apr 19 07:27:34 gaming kernel: PGD 0 P4D 0 
Apr 19 07:27:34 gaming kernel: Oops: 0000 [#1] SMP NOPTI
Apr 19 07:27:34 gaming kernel: CPU: 10 PID: 128 Comm: kworker/10:1 Not tainted 5.10.29 #1-NixOS
Apr 19 07:27:34 gaming kernel: Hardware name: Gigabyte Technology Co., Ltd. Z390 UD/Z390 UD, BIOS F6 01/16/2019
Apr 19 07:27:34 gaming kernel: Workqueue: events drm_sched_job_timedout [gpu_sched]
Apr 19 07:27:34 gaming kernel: RIP: 0010:kernel_queue_uninit+0xd/0xf0 [amdgpu]
Apr 19 07:27:34 gaming kernel: Code: ee 48 89 c7 e8 b4 f9 ff ff 84 c0 0f 84 1f 4d 1f 00 4c 89 e0 5d 41 5c 41 5d c3 0f 1f 00 0f 1f 44 00 00 55 48 8b 47 10 48 89 fd <8b> 50 28 83 fa 02 74 78 83 fa 03 0f 84 b1 00 00 00 48 8b 7f 08 4c
Apr 19 07:27:34 gaming kernel: RSP: 0018:ffffa42680597d50 EFLAGS: 00010246
Apr 19 07:27:34 gaming kernel: RAX: 0000000000000000 RBX: ffff93d70a6c5400 RCX: 0000000080800066
Apr 19 07:27:34 gaming kernel: RDX: 0000000080800067 RSI: 0000000000000001 RDI: ffff93da8fcc3680
Apr 19 07:27:34 gaming kernel: RBP: ffff93da8fcc3680 R08: 0000000000000000 R09: ffffffffc11d4200
Apr 19 07:27:34 gaming kernel: R10: ffff93d8ae9b1ac0 R11: 0000000000000001 R12: ffff93d70a6c54d0
Apr 19 07:27:34 gaming kernel: R13: ffff93d717f80000 R14: ffff93d701368000 R15: ffff93d7013680b0
Apr 19 07:27:34 gaming kernel: FS:  0000000000000000(0000) GS:ffff93de9dc80000(0000) knlGS:0000000000000000
Apr 19 07:27:34 gaming kernel: CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
Apr 19 07:27:34 gaming kernel: CR2: 0000000000000028 CR3: 00000006c7810003 CR4: 00000000003706e0
Apr 19 07:27:34 gaming kernel: DR0: 0000000000000000 DR1: 0000000000000000 DR2: 0000000000000000
Apr 19 07:27:34 gaming kernel: DR3: 0000000000000000 DR6: 00000000fffe0ff0 DR7: 0000000000000400
Apr 19 07:27:34 gaming kernel: Call Trace:
Apr 19 07:27:34 gaming kernel:  stop_cpsch+0xa0/0xc0 [amdgpu]
Apr 19 07:27:34 gaming kernel:  kgd2kfd_suspend.part.0+0x2f/0x40 [amdgpu]
Apr 19 07:27:34 gaming kernel:  kgd2kfd_pre_reset+0x3f/0x50 [amdgpu]
Apr 19 07:27:34 gaming kernel:  amdgpu_device_gpu_recover.cold+0x36e/0x95d [amdgpu]
Apr 19 07:27:34 gaming kernel:  amdgpu_job_timedout+0x11c/0x140 [amdgpu]
Apr 19 07:27:34 gaming kernel:  drm_sched_job_timedout+0x66/0xf0 [gpu_sched]
Apr 19 07:27:34 gaming kernel:  process_one_work+0x1df/0x370
Apr 19 07:27:34 gaming kernel:  worker_thread+0x50/0x400
Apr 19 07:27:34 gaming kernel:  ? process_one_work+0x370/0x370
Apr 19 07:27:34 gaming kernel:  kthread+0x11b/0x140
Apr 19 07:27:34 gaming kernel:  ? __kthread_bind_mask+0x60/0x60
Apr 19 07:27:34 gaming kernel:  ret_from_fork+0x22/0x30
Apr 19 07:27:34 gaming kernel: Modules linked in: af_packet rfcomm nf_conntrack_netlink nfnetlink xfrm_user xfrm_algo xt_addrtype br_netfilter overlay xt_CHECKSUM xt_MASQUERADE xt_conntrack ipt_REJECT nf_reject_ipv4 xt_tcpudp ip6table_mangle>
Apr 19 07:27:34 gaming kernel:  x86_pkg_temp_thermal snd_seq_device wmi_bmof intel_wmi_thunderbolt mac_hid intel_powerclamp snd_hda_codec btusb coretemp sch_fq_codel crc32_pclmul pwc btrtl iommu_v2 ghash_clmulni_intel gpu_sched aesni_intel s>
Apr 19 07:27:34 gaming kernel:  mbcache jbd2 sd_mod t10_pi crc_t10dif crct10dif_generic xhci_pci xhci_pci_renesas xhci_hcd ahci libahci libata usbcore scsi_mod crct10dif_pclmul crct10dif_common crc32c_intel usb_common rtc_cmos dm_mod
Apr 19 07:27:34 gaming kernel: CR2: 0000000000000028
Apr 19 07:27:34 gaming kernel: ---[ end trace f4917670a8b9373b ]---
Apr 19 07:27:34 gaming kernel: RIP: 0010:kernel_queue_uninit+0xd/0xf0 [amdgpu]
Apr 19 07:27:34 gaming kernel: Code: ee 48 89 c7 e8 b4 f9 ff ff 84 c0 0f 84 1f 4d 1f 00 4c 89 e0 5d 41 5c 41 5d c3 0f 1f 00 0f 1f 44 00 00 55 48 8b 47 10 48 89 fd <8b> 50 28 83 fa 02 74 78 83 fa 03 0f 84 b1 00 00 00 48 8b 7f 08 4c
Apr 19 07:27:34 gaming kernel: RSP: 0018:ffffa42680597d50 EFLAGS: 00010246
Apr 19 07:27:34 gaming kernel: RAX: 0000000000000000 RBX: ffff93d70a6c5400 RCX: 0000000080800066
Apr 19 07:27:34 gaming kernel: RDX: 0000000080800067 RSI: 0000000000000001 RDI: ffff93da8fcc3680
Apr 19 07:27:34 gaming kernel: RBP: ffff93da8fcc3680 R08: 0000000000000000 R09: ffffffffc11d4200
Apr 19 07:27:34 gaming kernel: R10: ffff93d8ae9b1ac0 R11: 0000000000000001 R12: ffff93d70a6c54d0
Apr 19 07:27:34 gaming kernel: R13: ffff93d717f80000 R14: ffff93d701368000 R15: ffff93d7013680b0
Apr 19 07:27:34 gaming kernel: FS:  0000000000000000(0000) GS:ffff93de9dc80000(0000) knlGS:0000000000000000
Apr 19 07:27:34 gaming kernel: CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
Apr 19 07:27:34 gaming kernel: CR2: 0000000000000028 CR3: 00000006c7810003 CR4: 00000000003706e0
Apr 19 07:27:34 gaming kernel: DR0: 0000000000000000 DR1: 0000000000000000 DR2: 0000000000000000
Apr 19 07:27:34 gaming kernel: DR3: 0000000000000000 DR6: 00000000fffe0ff0 DR7: 0000000000000400
Apr 19 07:27:34 gaming kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* ring sdma1 timeout, signaled seq=45897, emitted seq=45899
Apr 19 07:27:34 gaming kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* Process information: process  pid 0 thread  pid 0
Apr 19 07:27:34 gaming kernel: amdgpu 0000:01:00.0: amdgpu: GPU reset begin!
Apr 19 07:27:34 gaming kernel: amdgpu 0000:01:00.0: amdgpu: Bailing on TDR for s_job:b346, as another already in progress
Apr 19 07:27:40 gaming syncthing[12355]: [KS27C] 07:27:40 INFO: Detected 0 NAT services
Apr 19 07:27:44 gaming kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* ring sdma1 timeout, signaled seq=45897, emitted seq=45899
Apr 19 07:27:44 gaming kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* Process information: process  pid 0 thread  pid 0
Apr 19 07:27:44 gaming kernel: amdgpu 0000:01:00.0: amdgpu: GPU reset begin!
Apr 19 07:27:44 gaming kernel: amdgpu 0000:01:00.0: amdgpu: Bailing on TDR for s_job:b347, as another already in progress
```
  with kernel 5.4.111:
```
Apr 19 08:33:51 gaming kernel: BUG: kernel NULL pointer dereference, address: 0000000000000008
Apr 19 08:33:51 gaming kernel: #PF: supervisor read access in kernel mode
Apr 19 08:33:51 gaming kernel: #PF: error_code(0x0000) - not-present page
Apr 19 08:33:51 gaming kernel: PGD 0 P4D 0 
Apr 19 08:33:51 gaming kernel: Oops: 0000 [#2] SMP NOPTI
Apr 19 08:33:51 gaming kernel: CPU: 9 PID: 4555 Comm: chromium:shlo3 Tainted: G      D           5.4.111 #1-NixOS
Apr 19 08:33:51 gaming kernel: Hardware name: Gigabyte Technology Co., Ltd. Z390 UD/Z390 UD, BIOS F6 01/16/2019
Apr 19 08:33:51 gaming kernel: RIP: 0010:amdgpu_vm_sdma_commit+0x45/0x120 [amdgpu]
Apr 19 08:33:51 gaming kernel: Code: 8b 04 25 28 00 00 00 48 89 44 24 08 48 8b 47 08 4c 8b a2 88 01 00 00 41 8b 54 24 08 4c 8b a8 80 00 00 00 48 8b 80 c8 00 00 00 <48> 8b 40 08 48 8d 78 88 85 d2 0f 84 b3 00 00 00 48 8b 40 90 4c 89
Apr 19 08:33:51 gaming kernel: RSP: 0018:ffff9b58c3fab950 EFLAGS: 00010286
Apr 19 08:33:51 gaming kernel: RAX: 0000000000000000 RBX: ffff9b58c3fab9f0 RCX: 0000000000100400
Apr 19 08:33:51 gaming kernel: RDX: 0000000000000014 RSI: ffff9b58c3fabab0 RDI: ffff9b58c3fab9f0
Apr 19 08:33:51 gaming kernel: RBP: ffff9b58c3fabab0 R08: 0000000000000000 R09: 0000000000000011
Apr 19 08:33:51 gaming kernel: R10: 000000000000000f R11: 000000000000000d R12: ffff8b8ad69b11f8
Apr 19 08:33:51 gaming kernel: R13: ffff8b83d45cf800 R14: 0000000000200000 R15: 0000000000100200
Apr 19 08:33:51 gaming kernel: FS:  0000000000000000(0000) GS:ffff8b8adda40000(0000) knlGS:0000000000000000
Apr 19 08:33:51 gaming kernel: CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
Apr 19 08:33:51 gaming kernel: CR2: 0000000000000008 CR3: 0000000202a0a003 CR4: 00000000003606e0
Apr 19 08:33:51 gaming kernel: DR0: 0000000000000000 DR1: 0000000000000000 DR2: 0000000000000000
Apr 19 08:33:51 gaming kernel: DR3: 0000000000000000 DR6: 00000000fffe0ff0 DR7: 0000000000000400
Apr 19 08:33:51 gaming kernel: Call Trace:
Apr 19 08:33:51 gaming kernel:  amdgpu_vm_bo_update_mapping+0x5d1/0x800 [amdgpu]
Apr 19 08:33:51 gaming kernel:  amdgpu_vm_clear_freed+0xd2/0x1d0 [amdgpu]
Apr 19 08:33:51 gaming kernel:  amdgpu_gem_object_close+0x156/0x1c0 [amdgpu]
Apr 19 08:33:51 gaming kernel:  drm_gem_object_release_handle+0x30/0x90 [drm]
Apr 19 08:33:51 gaming kernel:  ? drm_gem_object_handle_put_unlocked+0xa0/0xa0 [drm]
Apr 19 08:33:51 gaming kernel:  idr_for_each+0x5e/0xd0
Apr 19 08:33:51 gaming kernel:  drm_gem_release+0x1c/0x30 [drm]
Apr 19 08:33:51 gaming kernel:  drm_file_free.part.0+0x259/0x2c0 [drm]
Apr 19 08:33:51 gaming kernel:  drm_release+0x4b/0x80 [drm]
Apr 19 08:33:51 gaming kernel:  __fput+0xb9/0x250
Apr 19 08:33:51 gaming kernel:  task_work_run+0x8a/0xb0
Apr 19 08:33:51 gaming kernel:  do_exit+0x35d/0xa00
Apr 19 08:33:51 gaming kernel:  do_group_exit+0x33/0xa0
Apr 19 08:33:51 gaming kernel:  get_signal+0x16e/0x890
Apr 19 08:33:51 gaming kernel:  ? __handle_mm_fault+0xa8b/0x1170
Apr 19 08:33:51 gaming kernel:  do_signal+0x36/0x630
Apr 19 08:33:51 gaming kernel:  ? __x64_sys_futex+0x134/0x170
Apr 19 08:33:51 gaming kernel:  exit_to_usermode_loop+0x6c/0xc0
Apr 19 08:33:51 gaming kernel:  do_syscall_64+0xff/0x120
Apr 19 08:33:51 gaming kernel:  entry_SYSCALL_64_after_hwframe+0x44/0xa9
Apr 19 08:33:51 gaming kernel: RIP: 0033:0x7f1205d7415d
Apr 19 08:33:51 gaming kernel: Code: Bad RIP value.
Apr 19 08:33:51 gaming kernel: RSP: 002b:00007f11da1a8540 EFLAGS: 00000246 ORIG_RAX: 00000000000000ca
Apr 19 08:33:51 gaming kernel: RAX: fffffffffffffe00 RBX: 00001f9800526330 RCX: 00007f1205d7415d
Apr 19 08:33:51 gaming kernel: RDX: 0000000000000000 RSI: 0000000000000080 RDI: 00001f9800526358
Apr 19 08:33:51 gaming kernel: RBP: 0000000000000004 R08: 0000000000000000 R09: 0000000000000003
Apr 19 08:33:51 gaming kernel: R10: 0000000000000000 R11: 0000000000000246 R12: 00001f9800526308
Apr 19 08:33:51 gaming kernel: R13: 0000000000000000 R14: 00001f9800526358 R15: 0000000000000000
Apr 19 08:33:51 gaming kernel: Modules linked in: af_packet rfcomm nf_conntrack_netlink nfnetlink xfrm_user xfrm_algo xt_addrtype br_netfilter overlay xt_CHECKSUM xt_MASQUERADE xt_conntrack ipt_REJECT nf_reject_ipv4 xt_tcpudp ip6table_mangle>
Apr 19 08:33:51 gaming kernel:  x86_pkg_temp_thermal intel_powerclamp coretemp snd_hda_intel amd_iommu_v2 crct10dif_pclmul snd_intel_nhlt crc32_pclmul gpu_sched ghash_clmulni_intel evdev mac_hid sch_fq_codel snd_hda_codec ttm aesni_intel cry>
Apr 19 08:33:51 gaming kernel: CR2: 0000000000000008
Apr 19 08:33:51 gaming kernel: ---[ end trace fcc74a8db9ca9156 ]---
Apr 19 08:33:51 gaming kernel: RIP: 0010:amdgpu_vm_sdma_commit+0x45/0x120 [amdgpu]
Apr 19 08:33:51 gaming kernel: Code: 8b 04 25 28 00 00 00 48 89 44 24 08 48 8b 47 08 4c 8b a2 88 01 00 00 41 8b 54 24 08 4c 8b a8 80 00 00 00 48 8b 80 c8 00 00 00 <48> 8b 40 08 48 8d 78 88 85 d2 0f 84 b3 00 00 00 48 8b 40 90 4c 89
Apr 19 08:33:51 gaming kernel: RSP: 0018:ffff9b58c118fa88 EFLAGS: 00010286
Apr 19 08:33:51 gaming kernel: RAX: 0000000000000000 RBX: ffff9b58c118fb28 RCX: 0000000000102840
Apr 19 08:33:51 gaming kernel: RDX: 0000000000000034 RSI: ffff9b58c118fbe8 RDI: ffff9b58c118fb28
Apr 19 08:33:51 gaming kernel: RBP: ffff9b58c118fbe8 R08: 0000000000000000 R09: 0000000000000000
Apr 19 08:33:51 gaming kernel: R10: 0000000000000031 R11: 0000000000000021 R12: ffff8b844b0155f8
Apr 19 08:33:51 gaming kernel: R13: ffff8b8ab2b5b000 R14: 0000000000061000 R15: 00000000001024a2
Apr 19 08:33:51 gaming kernel: FS:  0000000000000000(0000) GS:ffff8b8adda40000(0000) knlGS:0000000000000000
Apr 19 08:33:51 gaming kernel: CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
Apr 19 08:33:51 gaming kernel: CR2: 00007f1205d74133 CR3: 0000000202a0a003 CR4: 00000000003606e0
Apr 19 08:33:51 gaming kernel: DR0: 0000000000000000 DR1: 0000000000000000 DR2: 0000000000000000
Apr 19 08:33:51 gaming kernel: DR3: 0000000000000000 DR6: 00000000fffe0ff0 DR7: 0000000000000400
Apr 19 08:33:51 gaming kernel: Fixing recursive fault but reboot is needed!
```
  This is a log from a working resume:
```
Apr 19 06:34:37 gaming systemd[1]: Starting Pre-Sleep Actions...
Apr 19 06:34:37 gaming systemd[1]: pre-sleep.service: Succeeded.
Apr 19 06:34:37 gaming systemd[1]: Finished Pre-Sleep Actions.
Apr 19 06:34:37 gaming systemd[1]: Reached target Sleep.
Apr 19 06:34:37 gaming systemd[1]: Starting Restart Syncthing after resume...
Apr 19 06:34:37 gaming systemd[1]: Starting Suspend...
Apr 19 06:34:37 gaming systemd-sleep[6290]: Suspending system...
Apr 19 06:34:37 gaming kernel: PM: suspend entry (deep)
Apr 19 06:34:37 gaming kernel: Filesystems sync: 0.006 seconds

Apr 19 06:39:42 gaming kernel: Freezing user space processes ... (elapsed 0.001 seconds) done.
Apr 19 06:39:42 gaming kernel: OOM killer disabled.
Apr 19 06:39:42 gaming kernel: Freezing remaining freezable tasks ... (elapsed 0.000 seconds) done.
Apr 19 06:39:42 gaming kernel: printk: Suspending console(s) (use no_console_suspend to debug)
Apr 19 06:39:42 gaming kernel: serial 00:01: disabled
Apr 19 06:39:42 gaming kernel: sd 4:0:0:0: [sda] Synchronizing SCSI cache
Apr 19 06:39:42 gaming kernel: sd 4:0:0:0: [sda] Stopping disk
Apr 19 06:39:42 gaming kernel: ACPI: Preparing to enter system sleep state S3
Apr 19 06:39:42 gaming kernel: PM: Saving platform NVS memory
Apr 19 06:39:42 gaming kernel: Disabling non-boot CPUs ...
Apr 19 06:39:42 gaming kernel: smpboot: CPU 1 is now offline
Apr 19 06:39:42 gaming kernel: smpboot: CPU 2 is now offline
Apr 19 06:39:42 gaming kernel: smpboot: CPU 3 is now offline
Apr 19 06:39:42 gaming kernel: smpboot: CPU 4 is now offline
Apr 19 06:39:42 gaming kernel: smpboot: CPU 5 is now offline
Apr 19 06:39:42 gaming kernel: smpboot: CPU 6 is now offline
Apr 19 06:39:42 gaming kernel: smpboot: CPU 7 is now offline
Apr 19 06:39:42 gaming kernel: smpboot: CPU 8 is now offline
Apr 19 06:39:42 gaming kernel: smpboot: CPU 9 is now offline
Apr 19 06:39:42 gaming kernel: smpboot: CPU 10 is now offline
Apr 19 06:39:42 gaming kernel: smpboot: CPU 11 is now offline
Apr 19 06:39:42 gaming kernel: smpboot: CPU 12 is now offline
Apr 19 06:39:42 gaming kernel: smpboot: CPU 13 is now offline
Apr 19 06:39:42 gaming kernel: smpboot: CPU 14 is now offline
Apr 19 06:39:42 gaming kernel: smpboot: CPU 15 is now offline
Apr 19 06:39:42 gaming kernel: ACPI: Low-level resume complete
Apr 19 06:39:42 gaming kernel: PM: Restoring platform NVS memory
Apr 19 06:39:42 gaming kernel: smpboot: Scheduler frequency invariance went wobbly, disabling!
Apr 19 06:39:42 gaming kernel: Enabling non-boot CPUs ...
Apr 19 06:39:42 gaming kernel: x86: Booting SMP configuration:
Apr 19 06:39:42 gaming kernel: smpboot: Booting Node 0 Processor 1 APIC 0x2
Apr 19 06:39:42 gaming kernel: CPU1 is up
Apr 19 06:39:42 gaming kernel: smpboot: Booting Node 0 Processor 2 APIC 0x4
Apr 19 06:39:42 gaming kernel: CPU2 is up
Apr 19 06:39:42 gaming kernel: smpboot: Booting Node 0 Processor 3 APIC 0x6
Apr 19 06:39:42 gaming kernel: CPU3 is up
Apr 19 06:39:42 gaming kernel: smpboot: Booting Node 0 Processor 4 APIC 0x8
Apr 19 06:39:42 gaming kernel: CPU4 is up
Apr 19 06:39:42 gaming kernel: smpboot: Booting Node 0 Processor 5 APIC 0xa
Apr 19 06:39:42 gaming kernel: CPU5 is up
Apr 19 06:39:42 gaming kernel: smpboot: Booting Node 0 Processor 6 APIC 0xc
Apr 19 06:39:42 gaming kernel: CPU6 is up
Apr 19 06:39:42 gaming kernel: smpboot: Booting Node 0 Processor 7 APIC 0xe
Apr 19 06:39:42 gaming kernel: CPU7 is up
Apr 19 06:39:42 gaming kernel: smpboot: Booting Node 0 Processor 8 APIC 0x1
Apr 19 06:39:42 gaming kernel: CPU8 is up
Apr 19 06:39:42 gaming kernel: smpboot: Booting Node 0 Processor 9 APIC 0x3
Apr 19 06:39:42 gaming kernel: CPU9 is up
Apr 19 06:39:42 gaming kernel: smpboot: Booting Node 0 Processor 10 APIC 0x5
Apr 19 06:39:42 gaming kernel: CPU10 is up
Apr 19 06:39:42 gaming kernel: smpboot: Booting Node 0 Processor 11 APIC 0x7
Apr 19 06:39:42 gaming kernel: CPU11 is up
Apr 19 06:39:42 gaming kernel: smpboot: Booting Node 0 Processor 12 APIC 0x9
Apr 19 06:39:42 gaming kernel: CPU12 is up
Apr 19 06:39:42 gaming kernel: smpboot: Booting Node 0 Processor 13 APIC 0xb
Apr 19 06:39:42 gaming kernel: CPU13 is up
Apr 19 06:39:42 gaming kernel: smpboot: Booting Node 0 Processor 14 APIC 0xd
Apr 19 06:39:42 gaming kernel: CPU14 is up
Apr 19 06:39:42 gaming kernel: smpboot: Booting Node 0 Processor 15 APIC 0xf
Apr 19 06:39:42 gaming kernel: CPU15 is up
Apr 19 06:39:42 gaming kernel: ACPI: Waking up from system sleep state S3
Apr 19 06:39:42 gaming kernel: serial 00:01: activated
Apr 19 06:39:42 gaming kernel: nvme nvme0: Shutdown timeout set to 8 seconds
Apr 19 06:39:42 gaming kernel: sd 4:0:0:0: [sda] Starting disk
Apr 19 06:39:42 gaming kernel: nvme nvme0: 16/0/0 default/read/poll queues
Apr 19 06:39:42 gaming kernel: [drm] PCIE GART of 256M enabled (table at 0x000000F400000000).
Apr 19 06:39:42 gaming kernel: ata4: SATA link down (SStatus 4 SControl 300)
Apr 19 06:39:42 gaming kernel: ata1: SATA link down (SStatus 4 SControl 300)
Apr 19 06:39:42 gaming kernel: ata3: SATA link down (SStatus 4 SControl 300)
Apr 19 06:39:42 gaming kernel: ata5: SATA link up 6.0 Gbps (SStatus 133 SControl 300)
Apr 19 06:39:42 gaming kernel: ata6: SATA link down (SStatus 4 SControl 300)
Apr 19 06:39:42 gaming kernel: ata2: SATA link down (SStatus 4 SControl 300)
Apr 19 06:39:42 gaming kernel: ata5.00: supports DRM functions and may not be fully accessible
Apr 19 06:39:42 gaming kernel: ata5.00: disabling queued TRIM support
Apr 19 06:39:42 gaming kernel: ata5.00: supports DRM functions and may not be fully accessible
Apr 19 06:39:42 gaming kernel: ata5.00: disabling queued TRIM support
Apr 19 06:39:42 gaming kernel: ata5.00: configured for UDMA/133
Apr 19 06:39:42 gaming kernel: [drm] Fence fallback timer expired on ring sdma0
Apr 19 06:39:42 gaming kernel: [drm] Fence fallback timer expired on ring sdma0
Apr 19 06:39:42 gaming kernel: [drm] UVD and UVD ENC initialized successfully.
Apr 19 06:39:42 gaming kernel: [drm] VCE initialized successfully.
Apr 19 06:39:42 gaming kernel: acpi LNXPOWER:04: Turning OFF
Apr 19 06:39:42 gaming kernel: acpi LNXPOWER:00: Turning OFF
Apr 19 06:39:42 gaming kernel: OOM killer enabled.
Apr 19 06:39:42 gaming kernel: Restarting tasks ... 
Apr 19 06:39:42 gaming kernel: pwc: Logitech QuickCam 4000 Pro USB webcam detected.
Apr 19 06:39:42 gaming kernel: done.
Apr 19 06:39:42 gaming rtkit-daemon[1742]: The canary thread is apparently starving. Taking action.
Apr 19 06:39:42 gaming io.elementary.wingpanel.desktop[2370]: [2370:2390:0419/063942.319124:ERROR:connection_factory_impl.cc(428)] Failed to connect to MCS endpoint with error -106
Apr 19 06:39:42 gaming rtkit-daemon[1742]: Demoting known real-time threads.
Apr 19 06:39:42 gaming systemd[1]: syncthing.service: Succeeded.
Apr 19 06:39:42 gaming rtkit-daemon[1742]: Successfully demoted thread 2038 of process 1997.
Apr 19 06:39:42 gaming rtkit-daemon[1742]: Successfully demoted thread 2030 of process 1997.
Apr 19 06:39:42 gaming rtkit-daemon[1742]: Successfully demoted thread 2029 of process 1997.
Apr 19 06:39:42 gaming rtkit-daemon[1742]: Successfully demoted thread 2026 of process 1997.
Apr 19 06:39:42 gaming rtkit-daemon[1742]: Successfully demoted thread 2025 of process 1997.
Apr 19 06:39:42 gaming rtkit-daemon[1742]: Successfully demoted thread 1997 of process 1997.
Apr 19 06:39:42 gaming rtkit-daemon[1742]: Demoted 6 threads.
Apr 19 06:39:42 gaming systemd-sleep[6290]: System resumed.
Apr 19 06:39:42 gaming bluetoothd[949]: Controller resume with wake event 0x0
Apr 19 06:39:42 gaming kernel: PM: suspend exit
Apr 19 06:39:42 gaming systemd[1]: systemd-suspend.service: Succeeded.
Apr 19 06:39:42 gaming systemd[1]: Finished Suspend.
Apr 19 06:39:42 gaming systemd[1]: Stopped target Sleep.
Apr 19 06:39:42 gaming systemd[1]: Reached target Suspend.
Apr 19 06:39:42 gaming systemd[1]: Starting Post-Resume Actions...
Apr 19 06:39:42 gaming systemd-logind[835]: Operation 'sleep' finished.
Apr 19 06:39:42 gaming systemd[1]: Stopped target Suspend.
Apr 19 06:39:42 gaming ModemManager[2163]: <info>  [sleep-monitor] system is resuming
Apr 19 06:39:42 gaming systemd[1]: post-resume.service: Succeeded.
Apr 19 06:39:42 gaming systemd[1]: Finished Post-Resume Actions.
Apr 19 06:39:42 gaming systemd[1]: Reached target Post-Resume Actions.
Apr 19 06:39:42 gaming systemd[1]: Stopped target Post-Resume Actions.
```
no amdgpu or kernel errors

**To Reproduce**

With this i'm able to reproduce it reliably:

0. close every program except terminal

1. disable swap
```
sudo swapoff -a
```
1. fill 99.9% of RAM
```
nix run nixpkgs.stress-ng -c stress-ng --vm-bytes $(awk '/MemAvailable/{printf "%d\n", $2 * 0.999;}' < /proc/meminfo)k --vm-keep -m 1
```
2. suspend the system. it can take some time until the system actually turns off
3. try to resume. the system does power on, but i see a black screen. at that point, kernel errors are written to journal
4. you have to hard shutdown the system by holding the power button
5. start the system and check journal for kernel errors

**Expected behavior**
Suspend and resume without issues

**Additional context**
I'm using the Pantheon desktop and have an AMD RX 480.

Upstream issue: https://gitlab.freedesktop.org/drm/amd/-/issues/1575

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.29, NixOS, 21.05pre283151.e5cc06a1e80 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"home-manager-20.09, nixos-21.05pre283151.e5cc06a1e80, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Also reproducible with linux kernel version:

- 5.11.13
- 5.4.111

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119843

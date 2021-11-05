From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Docker hangs when using XFS
Date: Fri, 05 Nov 2021 20:10:19 +0000
Message-ID: <144787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144787
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Docker hangs when waiting for XFS overlay to finish I/O operations.

### Steps To Reproduce
Steps to reproduce the behavior:
1. start any docker container

### Expected behavior
The container / docker daemon starts and runs without issues.

### Additional context

Docker container config:
```nix
{...}:

{
  virtualisation.oci-containers.containers."overseerr" = {
    image = "sctx/overseerr:latest";
    volumes = [ "/var/lib/overseerr:/app/config" ];
    environment = {
      "LOG_LEVEL" = "debug";
      "TZ" = "Europe/Rome";
    };
  };
}
```
```console
[Fri Nov  5 21:02:26 2021] INFO: task kworker/u64:5:325 blocked for more than 122 seconds.
[Fri Nov  5 21:02:26 2021]       Tainted: P           O      5.10.76 #1-NixOS
[Fri Nov  5 21:02:26 2021] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
[Fri Nov  5 21:02:26 2021] task:kworker/u64:5   state:D stack:    0 pid:  325 ppid:     2 flags:0x00004000
[Fri Nov  5 21:02:26 2021] Workqueue: writeback wb_workfn (flush-254:1)
[Fri Nov  5 21:02:26 2021] Call Trace:
[Fri Nov  5 21:02:26 2021]  __schedule+0x217/0x830
[Fri Nov  5 21:02:26 2021]  ? usleep_range+0x80/0x80
[Fri Nov  5 21:02:26 2021]  schedule+0x46/0xb0
[Fri Nov  5 21:02:26 2021]  schedule_timeout+0xff/0x140
[Fri Nov  5 21:02:26 2021]  ? _xfs_buf_ioapply+0x31a/0x430 [xfs]
[Fri Nov  5 21:02:26 2021]  __wait_for_common+0xae/0x160
[Fri Nov  5 21:02:26 2021]  xfs_buf_iowait+0x1f/0xa0 [xfs]
[Fri Nov  5 21:02:26 2021]  __xfs_buf_submit+0xfe/0x1b0 [xfs]
[Fri Nov  5 21:02:26 2021]  xfs_buf_read_map+0x118/0x280 [xfs]
[Fri Nov  5 21:02:26 2021]  ? xfs_alloc_read_agfl+0x82/0xc0 [xfs]
[Fri Nov  5 21:02:26 2021]  xfs_trans_read_buf_map+0x12d/0x2a0 [xfs]
[Fri Nov  5 21:02:26 2021]  ? xfs_alloc_read_agfl+0x82/0xc0 [xfs]
[Fri Nov  5 21:02:26 2021]  xfs_alloc_read_agfl+0x82/0xc0 [xfs]
[Fri Nov  5 21:02:26 2021]  xfs_alloc_fix_freelist+0x1ac/0x460 [xfs]
[Fri Nov  5 21:02:26 2021]  xfs_alloc_vextent+0x168/0x460 [xfs]
[Fri Nov  5 21:02:26 2021]  xfs_bmap_btalloc+0x45b/0x830 [xfs]
[Fri Nov  5 21:02:26 2021]  xfs_bmapi_allocate+0xe4/0x300 [xfs]
[Fri Nov  5 21:02:26 2021]  xfs_bmapi_convert_delalloc+0x230/0x490 [xfs]
[Fri Nov  5 21:02:26 2021]  xfs_map_blocks+0x1b0/0x400 [xfs]
[Fri Nov  5 21:02:26 2021]  iomap_do_writepage+0x163/0x850
[Fri Nov  5 21:02:26 2021]  ? __mod_memcg_lruvec_state+0x21/0xe0
[Fri Nov  5 21:02:26 2021]  write_cache_pages+0x186/0x3d0
[Fri Nov  5 21:02:26 2021]  ? iomap_migrate_page+0xc0/0xc0
[Fri Nov  5 21:02:26 2021]  ? submit_bio_noacct+0x117/0x420
[Fri Nov  5 21:02:26 2021]  iomap_writepages+0x1c/0x40
[Fri Nov  5 21:02:26 2021]  xfs_vm_writepages+0x64/0x90 [xfs]
[Fri Nov  5 21:02:26 2021]  do_writepages+0x34/0xc0
[Fri Nov  5 21:02:26 2021]  ? wb_calc_thresh+0x4f/0x70
[Fri Nov  5 21:02:26 2021]  __writeback_single_inode+0x39/0x2a0
[Fri Nov  5 21:02:26 2021]  writeback_sb_inodes+0x200/0x470
[Fri Nov  5 21:02:26 2021]  __writeback_inodes_wb+0x4c/0xe0
[Fri Nov  5 21:02:26 2021]  wb_writeback+0x1d8/0x290
[Fri Nov  5 21:02:26 2021]  wb_workfn+0x2de/0x4d0
[Fri Nov  5 21:02:26 2021]  ? __switch_to_asm+0x42/0x70
[Fri Nov  5 21:02:26 2021]  ? __switch_to+0x114/0x3e0
[Fri Nov  5 21:02:26 2021]  process_one_work+0x1df/0x370
[Fri Nov  5 21:02:26 2021]  worker_thread+0x50/0x400
[Fri Nov  5 21:02:26 2021]  ? process_one_work+0x370/0x370
[Fri Nov  5 21:02:26 2021]  kthread+0x11b/0x140
[Fri Nov  5 21:02:26 2021]  ? __kthread_bind_mask+0x60/0x60
[Fri Nov  5 21:02:26 2021]  ret_from_fork+0x22/0x30
[Fri Nov  5 21:02:26 2021] INFO: task exe:37475 blocked for more than 122 seconds.
[Fri Nov  5 21:02:26 2021]       Tainted: P           O      5.10.76 #1-NixOS
[Fri Nov  5 21:02:26 2021] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
[Fri Nov  5 21:02:26 2021] task:exe             state:D stack:    0 pid:37475 ppid: 26315 flags:0x00000000
[Fri Nov  5 21:02:26 2021] Call Trace:
[Fri Nov  5 21:02:26 2021]  __schedule+0x217/0x830
[Fri Nov  5 21:02:26 2021]  ? usleep_range+0x80/0x80
[Fri Nov  5 21:02:26 2021]  schedule+0x46/0xb0
[Fri Nov  5 21:02:26 2021]  schedule_timeout+0xff/0x140
[Fri Nov  5 21:02:26 2021]  ? blk_finish_plug+0x21/0x30
[Fri Nov  5 21:02:26 2021]  ? _xfs_buf_ioapply+0x31a/0x430 [xfs]
[Fri Nov  5 21:02:26 2021]  __wait_for_common+0xae/0x160
[Fri Nov  5 21:02:26 2021]  xfs_buf_iowait+0x1f/0xa0 [xfs]
[Fri Nov  5 21:02:26 2021]  __xfs_buf_submit+0xfe/0x1b0 [xfs]
[Fri Nov  5 21:02:26 2021]  xfs_buf_read_map+0x118/0x280 [xfs]
[Fri Nov  5 21:02:26 2021]  ? xfs_alloc_read_agfl+0x82/0xc0 [xfs]
[Fri Nov  5 21:02:26 2021]  xfs_trans_read_buf_map+0x12d/0x2a0 [xfs]
[Fri Nov  5 21:02:26 2021]  ? xfs_alloc_read_agfl+0x82/0xc0 [xfs]
[Fri Nov  5 21:02:26 2021]  xfs_alloc_read_agfl+0x82/0xc0 [xfs]
[Fri Nov  5 21:02:26 2021]  xfs_alloc_fix_freelist+0x1ac/0x460 [xfs]
[Fri Nov  5 21:02:26 2021]  xfs_alloc_vextent+0x231/0x460 [xfs]
[Fri Nov  5 21:02:26 2021]  xfs_ialloc_ag_alloc+0x173/0x680 [xfs]
[Fri Nov  5 21:02:26 2021]  ? xfs_trans_read_buf_map+0x190/0x2a0 [xfs]
[Fri Nov  5 21:02:26 2021]  xfs_dialloc+0x11a/0x2e0 [xfs]
[Fri Nov  5 21:02:26 2021]  ? xlog_ticket_alloc+0x2e/0xb0 [xfs]
[Fri Nov  5 21:02:26 2021]  xfs_ialloc+0x6c/0x550 [xfs]
[Fri Nov  5 21:02:26 2021]  xfs_dir_ialloc+0x64/0x210 [xfs]
[Fri Nov  5 21:02:26 2021]  xfs_create+0x220/0x560 [xfs]
[Fri Nov  5 21:02:26 2021]  xfs_generic_create+0x247/0x320 [xfs]
[Fri Nov  5 21:02:26 2021]  path_openat+0xdd7/0x1070
[Fri Nov  5 21:02:26 2021]  do_filp_open+0x88/0x130
[Fri Nov  5 21:02:26 2021]  ? getname_flags.part.0+0x29/0x1a0
[Fri Nov  5 21:02:26 2021]  do_sys_openat2+0x97/0x150
[Fri Nov  5 21:02:26 2021]  __x64_sys_openat+0x54/0x90
[Fri Nov  5 21:02:26 2021]  do_syscall_64+0x33/0x40
[Fri Nov  5 21:02:26 2021]  entry_SYSCALL_64_after_hwframe+0x44/0xa9
[Fri Nov  5 21:02:26 2021] RIP: 0033:0x555c6543860a
[Fri Nov  5 21:02:26 2021] RSP: 002b:000000c00169f388 EFLAGS: 00000212 ORIG_RAX: 0000000000000101
[Fri Nov  5 21:02:26 2021] RAX: ffffffffffffffda RBX: 000000c00008c800 RCX: 0000555c6543860a
[Fri Nov  5 21:02:26 2021] RDX: 0000000000080041 RSI: 000000c000f9c360 RDI: ffffffffffffff9c
[Fri Nov  5 21:02:26 2021] RBP: 000000c00169f408 R08: 0000000000000000 R09: 0000000000000000
[Fri Nov  5 21:02:26 2021] R10: 00000000000001a4 R11: 0000000000000212 R12: 0000000000000000
[Fri Nov  5 21:02:26 2021] R13: 0000000000000001 R14: 000000000000000a R15: ffffffffffffffff
[Fri Nov  5 21:04:29 2021] INFO: task kworker/15:1:181 blocked for more than 122 seconds.
[Fri Nov  5 21:04:29 2021]       Tainted: P           O      5.10.76 #1-NixOS
[Fri Nov  5 21:04:29 2021] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
[Fri Nov  5 21:04:29 2021] task:kworker/15:1    state:D stack:    0 pid:  181 ppid:     2 flags:0x00004000
[Fri Nov  5 21:04:29 2021] Workqueue: xfs-sync/dm-1 xfs_log_worker [xfs]
[Fri Nov  5 21:04:29 2021] Call Trace:
[Fri Nov  5 21:04:29 2021]  __schedule+0x217/0x830
[Fri Nov  5 21:04:29 2021]  ? usleep_range+0x80/0x80
[Fri Nov  5 21:04:29 2021]  schedule+0x46/0xb0
[Fri Nov  5 21:04:29 2021]  schedule_timeout+0xff/0x140
[Fri Nov  5 21:04:29 2021]  ? try_to_wake_up+0x63/0x430
[Fri Nov  5 21:04:29 2021]  __wait_for_common+0xae/0x160
[Fri Nov  5 21:04:29 2021]  flush_work+0x5c/0x80
[Fri Nov  5 21:04:29 2021]  ? worker_detach_from_pool+0xa0/0xa0
[Fri Nov  5 21:04:29 2021]  xlog_cil_force_lsn+0x71/0x220 [xfs]
[Fri Nov  5 21:04:29 2021]  xfs_log_force+0x7a/0x1b0 [xfs]
[Fri Nov  5 21:04:29 2021]  xfs_log_worker+0x31/0x130 [xfs]
[Fri Nov  5 21:04:29 2021]  process_one_work+0x1df/0x370
[Fri Nov  5 21:04:29 2021]  worker_thread+0x50/0x400
[Fri Nov  5 21:04:29 2021]  ? process_one_work+0x370/0x370
[Fri Nov  5 21:04:29 2021]  kthread+0x11b/0x140
[Fri Nov  5 21:04:29 2021]  ? __kthread_bind_mask+0x60/0x60
[Fri Nov  5 21:04:29 2021]  ret_from_fork+0x22/0x30
[Fri Nov  5 21:04:29 2021] INFO: task kworker/u64:5:325 blocked for more than 245 seconds.
[Fri Nov  5 21:04:29 2021]       Tainted: P           O      5.10.76 #1-NixOS
[Fri Nov  5 21:04:29 2021] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
[Fri Nov  5 21:04:29 2021] task:kworker/u64:5   state:D stack:    0 pid:  325 ppid:     2 flags:0x00004000
[Fri Nov  5 21:04:29 2021] Workqueue: writeback wb_workfn (flush-254:1)
[Fri Nov  5 21:04:29 2021] Call Trace:
[Fri Nov  5 21:04:29 2021]  __schedule+0x217/0x830
[Fri Nov  5 21:04:29 2021]  ? usleep_range+0x80/0x80
[Fri Nov  5 21:04:29 2021]  schedule+0x46/0xb0
[Fri Nov  5 21:04:29 2021]  schedule_timeout+0xff/0x140
[Fri Nov  5 21:04:29 2021]  ? _xfs_buf_ioapply+0x31a/0x430 [xfs]
[Fri Nov  5 21:04:29 2021]  __wait_for_common+0xae/0x160
[Fri Nov  5 21:04:29 2021]  xfs_buf_iowait+0x1f/0xa0 [xfs]
[Fri Nov  5 21:04:29 2021]  __xfs_buf_submit+0xfe/0x1b0 [xfs]
[Fri Nov  5 21:04:29 2021]  xfs_buf_read_map+0x118/0x280 [xfs]
[Fri Nov  5 21:04:29 2021]  ? xfs_alloc_read_agfl+0x82/0xc0 [xfs]
[Fri Nov  5 21:04:29 2021]  xfs_trans_read_buf_map+0x12d/0x2a0 [xfs]
[Fri Nov  5 21:04:29 2021]  ? xfs_alloc_read_agfl+0x82/0xc0 [xfs]
[Fri Nov  5 21:04:29 2021]  xfs_alloc_read_agfl+0x82/0xc0 [xfs]
[Fri Nov  5 21:04:29 2021]  xfs_alloc_fix_freelist+0x1ac/0x460 [xfs]
[Fri Nov  5 21:04:29 2021]  xfs_alloc_vextent+0x168/0x460 [xfs]
[Fri Nov  5 21:04:29 2021]  xfs_bmap_btalloc+0x45b/0x830 [xfs]
[Fri Nov  5 21:04:29 2021]  xfs_bmapi_allocate+0xe4/0x300 [xfs]
[Fri Nov  5 21:04:29 2021]  xfs_bmapi_convert_delalloc+0x230/0x490 [xfs]
[Fri Nov  5 21:04:29 2021]  xfs_map_blocks+0x1b0/0x400 [xfs]
[Fri Nov  5 21:04:29 2021]  iomap_do_writepage+0x163/0x850
[Fri Nov  5 21:04:29 2021]  ? __mod_memcg_lruvec_state+0x21/0xe0
[Fri Nov  5 21:04:29 2021]  write_cache_pages+0x186/0x3d0
[Fri Nov  5 21:04:29 2021]  ? iomap_migrate_page+0xc0/0xc0
[Fri Nov  5 21:04:29 2021]  ? submit_bio_noacct+0x117/0x420
[Fri Nov  5 21:04:29 2021]  iomap_writepages+0x1c/0x40
[Fri Nov  5 21:04:29 2021]  xfs_vm_writepages+0x64/0x90 [xfs]
[Fri Nov  5 21:04:29 2021]  do_writepages+0x34/0xc0
[Fri Nov  5 21:04:29 2021]  ? wb_calc_thresh+0x4f/0x70
[Fri Nov  5 21:04:29 2021]  __writeback_single_inode+0x39/0x2a0
[Fri Nov  5 21:04:29 2021]  writeback_sb_inodes+0x200/0x470
[Fri Nov  5 21:04:29 2021]  __writeback_inodes_wb+0x4c/0xe0
[Fri Nov  5 21:04:29 2021]  wb_writeback+0x1d8/0x290
[Fri Nov  5 21:04:29 2021]  wb_workfn+0x2de/0x4d0
[Fri Nov  5 21:04:29 2021]  ? __switch_to_asm+0x42/0x70
[Fri Nov  5 21:04:29 2021]  ? __switch_to+0x114/0x3e0
[Fri Nov  5 21:04:29 2021]  process_one_work+0x1df/0x370
[Fri Nov  5 21:04:29 2021]  worker_thread+0x50/0x400
[Fri Nov  5 21:04:29 2021]  ? process_one_work+0x370/0x370
[Fri Nov  5 21:04:29 2021]  kthread+0x11b/0x140
[Fri Nov  5 21:04:29 2021]  ? __kthread_bind_mask+0x60/0x60
[Fri Nov  5 21:04:29 2021]  ret_from_fork+0x22/0x30
[Fri Nov  5 21:04:29 2021] INFO: task kworker/u64:11:343 blocked for more than 122 seconds.
[Fri Nov  5 21:04:29 2021]       Tainted: P           O      5.10.76 #1-NixOS
[Fri Nov  5 21:04:29 2021] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
[Fri Nov  5 21:04:29 2021] task:kworker/u64:11  state:D stack:    0 pid:  343 ppid:     2 flags:0x00004000
[Fri Nov  5 21:04:29 2021] Workqueue: xfs-cil/dm-1 xlog_cil_push_work [xfs]
[Fri Nov  5 21:04:29 2021] Call Trace:
[Fri Nov  5 21:04:29 2021]  __schedule+0x217/0x830
[Fri Nov  5 21:04:29 2021]  ? __wb_calc_thresh+0x3a/0x120
[Fri Nov  5 21:04:29 2021]  schedule+0x46/0xb0
[Fri Nov  5 21:04:29 2021]  xlog_state_get_iclog_space+0x1a6/0x2d0 [xfs]
[Fri Nov  5 21:04:29 2021]  ? wake_up_q+0xa0/0xa0
[Fri Nov  5 21:04:29 2021]  xlog_write+0x155/0x770 [xfs]
[Fri Nov  5 21:04:29 2021]  xlog_cil_push_work+0x272/0x500 [xfs]
[Fri Nov  5 21:04:29 2021]  ? __switch_to_asm+0x42/0x70
[Fri Nov  5 21:04:29 2021]  ? __switch_to+0x114/0x3e0
[Fri Nov  5 21:04:29 2021]  process_one_work+0x1df/0x370
[Fri Nov  5 21:04:29 2021]  worker_thread+0x214/0x400
[Fri Nov  5 21:04:29 2021]  ? process_one_work+0x370/0x370
[Fri Nov  5 21:04:29 2021]  kthread+0x11b/0x140
[Fri Nov  5 21:04:29 2021]  ? __kthread_bind_mask+0x60/0x60
[Fri Nov  5 21:04:29 2021]  ret_from_fork+0x22/0x30
[Fri Nov  5 21:04:29 2021] INFO: task exe:37475 blocked for more than 245 seconds.
[Fri Nov  5 21:04:29 2021]       Tainted: P           O      5.10.76 #1-NixOS
[Fri Nov  5 21:04:29 2021] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
[Fri Nov  5 21:04:29 2021] task:exe             state:D stack:    0 pid:37475 ppid: 26315 flags:0x00000000
[Fri Nov  5 21:04:29 2021] Call Trace:
[Fri Nov  5 21:04:29 2021]  __schedule+0x217/0x830
[Fri Nov  5 21:04:29 2021]  ? usleep_range+0x80/0x80
[Fri Nov  5 21:04:29 2021]  schedule+0x46/0xb0
[Fri Nov  5 21:04:29 2021]  schedule_timeout+0xff/0x140
[Fri Nov  5 21:04:29 2021]  ? blk_finish_plug+0x21/0x30
[Fri Nov  5 21:04:29 2021]  ? _xfs_buf_ioapply+0x31a/0x430 [xfs]
[Fri Nov  5 21:04:29 2021]  __wait_for_common+0xae/0x160
[Fri Nov  5 21:04:29 2021]  xfs_buf_iowait+0x1f/0xa0 [xfs]
[Fri Nov  5 21:04:29 2021]  __xfs_buf_submit+0xfe/0x1b0 [xfs]
[Fri Nov  5 21:04:29 2021]  xfs_buf_read_map+0x118/0x280 [xfs]
[Fri Nov  5 21:04:29 2021]  ? xfs_alloc_read_agfl+0x82/0xc0 [xfs]
[Fri Nov  5 21:04:29 2021]  xfs_trans_read_buf_map+0x12d/0x2a0 [xfs]
[Fri Nov  5 21:04:29 2021]  ? xfs_alloc_read_agfl+0x82/0xc0 [xfs]
[Fri Nov  5 21:04:29 2021]  xfs_alloc_read_agfl+0x82/0xc0 [xfs]
[Fri Nov  5 21:04:29 2021]  xfs_alloc_fix_freelist+0x1ac/0x460 [xfs]
[Fri Nov  5 21:04:29 2021]  xfs_alloc_vextent+0x231/0x460 [xfs]
[Fri Nov  5 21:04:29 2021]  xfs_ialloc_ag_alloc+0x173/0x680 [xfs]
[Fri Nov  5 21:04:29 2021]  ? xfs_trans_read_buf_map+0x190/0x2a0 [xfs]
[Fri Nov  5 21:04:29 2021]  xfs_dialloc+0x11a/0x2e0 [xfs]
[Fri Nov  5 21:04:29 2021]  ? xlog_ticket_alloc+0x2e/0xb0 [xfs]
[Fri Nov  5 21:04:29 2021]  xfs_ialloc+0x6c/0x550 [xfs]
[Fri Nov  5 21:04:29 2021]  xfs_dir_ialloc+0x64/0x210 [xfs]
[Fri Nov  5 21:04:29 2021]  xfs_create+0x220/0x560 [xfs]
[Fri Nov  5 21:04:29 2021]  xfs_generic_create+0x247/0x320 [xfs]
[Fri Nov  5 21:04:29 2021]  path_openat+0xdd7/0x1070
[Fri Nov  5 21:04:29 2021]  do_filp_open+0x88/0x130
[Fri Nov  5 21:04:29 2021]  ? getname_flags.part.0+0x29/0x1a0
[Fri Nov  5 21:04:29 2021]  do_sys_openat2+0x97/0x150
[Fri Nov  5 21:04:29 2021]  __x64_sys_openat+0x54/0x90
[Fri Nov  5 21:04:29 2021]  do_syscall_64+0x33/0x40
[Fri Nov  5 21:04:29 2021]  entry_SYSCALL_64_after_hwframe+0x44/0xa9
[Fri Nov  5 21:04:29 2021] RIP: 0033:0x555c6543860a
[Fri Nov  5 21:04:29 2021] RSP: 002b:000000c00169f388 EFLAGS: 00000212 ORIG_RAX: 0000000000000101
[Fri Nov  5 21:04:29 2021] RAX: ffffffffffffffda RBX: 000000c00008c800 RCX: 0000555c6543860a
[Fri Nov  5 21:04:29 2021] RDX: 0000000000080041 RSI: 000000c000f9c360 RDI: ffffffffffffff9c
[Fri Nov  5 21:04:29 2021] RBP: 000000c00169f408 R08: 0000000000000000 R09: 0000000000000000
[Fri Nov  5 21:04:29 2021] R10: 00000000000001a4 R11: 0000000000000212 R12: 0000000000000000
[Fri Nov  5 21:04:29 2021] R13: 0000000000000001 R14: 000000000000000a R15: ffffffffffffffff
[Fri Nov  5 21:06:32 2021] INFO: task kworker/15:1:181 blocked for more than 245 seconds.
[Fri Nov  5 21:06:32 2021]       Tainted: P           O      5.10.76 #1-NixOS
[Fri Nov  5 21:06:32 2021] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
[Fri Nov  5 21:06:32 2021] task:kworker/15:1    state:D stack:    0 pid:  181 ppid:     2 flags:0x00004000
[Fri Nov  5 21:06:32 2021] Workqueue: xfs-sync/dm-1 xfs_log_worker [xfs]
[Fri Nov  5 21:06:32 2021] Call Trace:
[Fri Nov  5 21:06:32 2021]  __schedule+0x217/0x830
[Fri Nov  5 21:06:32 2021]  ? usleep_range+0x80/0x80
[Fri Nov  5 21:06:32 2021]  schedule+0x46/0xb0
[Fri Nov  5 21:06:32 2021]  schedule_timeout+0xff/0x140
[Fri Nov  5 21:06:32 2021]  ? try_to_wake_up+0x63/0x430
[Fri Nov  5 21:06:32 2021]  __wait_for_common+0xae/0x160
[Fri Nov  5 21:06:32 2021]  flush_work+0x5c/0x80
[Fri Nov  5 21:06:32 2021]  ? worker_detach_from_pool+0xa0/0xa0
[Fri Nov  5 21:06:32 2021]  xlog_cil_force_lsn+0x71/0x220 [xfs]
[Fri Nov  5 21:06:32 2021]  xfs_log_force+0x7a/0x1b0 [xfs]
[Fri Nov  5 21:06:32 2021]  xfs_log_worker+0x31/0x130 [xfs]
[Fri Nov  5 21:06:32 2021]  process_one_work+0x1df/0x370
[Fri Nov  5 21:06:32 2021]  worker_thread+0x50/0x400
[Fri Nov  5 21:06:32 2021]  ? process_one_work+0x370/0x370
[Fri Nov  5 21:06:32 2021]  kthread+0x11b/0x140
[Fri Nov  5 21:06:32 2021]  ? __kthread_bind_mask+0x60/0x60
[Fri Nov  5 21:06:32 2021]  ret_from_fork+0x22/0x30
[Fri Nov  5 21:06:32 2021] INFO: task kworker/u64:5:325 blocked for more than 368 seconds.
[Fri Nov  5 21:06:32 2021]       Tainted: P           O      5.10.76 #1-NixOS
[Fri Nov  5 21:06:32 2021] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
[Fri Nov  5 21:06:32 2021] task:kworker/u64:5   state:D stack:    0 pid:  325 ppid:     2 flags:0x00004000
[Fri Nov  5 21:06:32 2021] Workqueue: writeback wb_workfn (flush-254:1)
[Fri Nov  5 21:06:32 2021] Call Trace:
[Fri Nov  5 21:06:32 2021]  __schedule+0x217/0x830
[Fri Nov  5 21:06:32 2021]  ? usleep_range+0x80/0x80
[Fri Nov  5 21:06:32 2021]  schedule+0x46/0xb0
[Fri Nov  5 21:06:32 2021]  schedule_timeout+0xff/0x140
[Fri Nov  5 21:06:32 2021]  ? _xfs_buf_ioapply+0x31a/0x430 [xfs]
[Fri Nov  5 21:06:32 2021]  __wait_for_common+0xae/0x160
[Fri Nov  5 21:06:32 2021]  xfs_buf_iowait+0x1f/0xa0 [xfs]
[Fri Nov  5 21:06:32 2021]  __xfs_buf_submit+0xfe/0x1b0 [xfs]
[Fri Nov  5 21:06:32 2021]  xfs_buf_read_map+0x118/0x280 [xfs]
[Fri Nov  5 21:06:32 2021]  ? xfs_alloc_read_agfl+0x82/0xc0 [xfs]
[Fri Nov  5 21:06:32 2021]  xfs_trans_read_buf_map+0x12d/0x2a0 [xfs]
[Fri Nov  5 21:06:32 2021]  ? xfs_alloc_read_agfl+0x82/0xc0 [xfs]
[Fri Nov  5 21:06:32 2021]  xfs_alloc_read_agfl+0x82/0xc0 [xfs]
[Fri Nov  5 21:06:32 2021]  xfs_alloc_fix_freelist+0x1ac/0x460 [xfs]
[Fri Nov  5 21:06:32 2021]  xfs_alloc_vextent+0x168/0x460 [xfs]
[Fri Nov  5 21:06:32 2021]  xfs_bmap_btalloc+0x45b/0x830 [xfs]
[Fri Nov  5 21:06:32 2021]  xfs_bmapi_allocate+0xe4/0x300 [xfs]
[Fri Nov  5 21:06:32 2021]  xfs_bmapi_convert_delalloc+0x230/0x490 [xfs]
[Fri Nov  5 21:06:32 2021]  xfs_map_blocks+0x1b0/0x400 [xfs]
[Fri Nov  5 21:06:32 2021]  iomap_do_writepage+0x163/0x850
[Fri Nov  5 21:06:32 2021]  ? __mod_memcg_lruvec_state+0x21/0xe0
[Fri Nov  5 21:06:32 2021]  write_cache_pages+0x186/0x3d0
[Fri Nov  5 21:06:32 2021]  ? iomap_migrate_page+0xc0/0xc0
[Fri Nov  5 21:06:32 2021]  ? submit_bio_noacct+0x117/0x420
[Fri Nov  5 21:06:32 2021]  iomap_writepages+0x1c/0x40
[Fri Nov  5 21:06:32 2021]  xfs_vm_writepages+0x64/0x90 [xfs]
[Fri Nov  5 21:06:32 2021]  do_writepages+0x34/0xc0
[Fri Nov  5 21:06:32 2021]  ? wb_calc_thresh+0x4f/0x70
[Fri Nov  5 21:06:32 2021]  __writeback_single_inode+0x39/0x2a0
[Fri Nov  5 21:06:32 2021]  writeback_sb_inodes+0x200/0x470
[Fri Nov  5 21:06:32 2021]  __writeback_inodes_wb+0x4c/0xe0
[Fri Nov  5 21:06:32 2021]  wb_writeback+0x1d8/0x290
[Fri Nov  5 21:06:32 2021]  wb_workfn+0x2de/0x4d0
[Fri Nov  5 21:06:32 2021]  ? __switch_to_asm+0x42/0x70
[Fri Nov  5 21:06:32 2021]  ? __switch_to+0x114/0x3e0
[Fri Nov  5 21:06:32 2021]  process_one_work+0x1df/0x370
[Fri Nov  5 21:06:32 2021]  worker_thread+0x50/0x400
[Fri Nov  5 21:06:32 2021]  ? process_one_work+0x370/0x370
[Fri Nov  5 21:06:32 2021]  kthread+0x11b/0x140
[Fri Nov  5 21:06:32 2021]  ? __kthread_bind_mask+0x60/0x60
[Fri Nov  5 21:06:32 2021]  ret_from_fork+0x22/0x30
```
### Notify maintainers

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.76, NixOS, 21.05.20211104.96ded94 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20211006_53e4794`
 - channels(root): `"nixos-21.05.2549.a1007637cea, home-manager-21.05, nixos-unstable-21.11pre304920.dd98b100651"`
 - channels(giulio): `""`
 - nixpkgs: `/nix/store/l51gcmhyz7a0gjfl45awdb6wvcaksfxb-source`


```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144787

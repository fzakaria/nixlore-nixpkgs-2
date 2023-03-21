From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rt_6_1: init at 6.1.19-rt8
Date: Tue, 21 Mar 2023 22:09:30 +0000
Message-ID: <222174.c1478654976@nixpkgs.nixlore.dev>
In-Reply-To: <222174@nixpkgs.nixlore.dev>
References: <222174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222174#issuecomment-1478654976
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running with this kernel now. It has some serious issues, but when it boots OK it seems to work well.

The issues I encountered:

1. Occasionally it does not boot at all, the screen is stuck at EFI stub messages. I think this is a variation of the next issue.
2. When it boots, it prints at least one BUG into dmesg (and then the kernel continues to print normal dmesg messages into the console). For example:
```
[    0.347083] BUG: scheduling while atomic: swapper/2/0/0x00010002
[    0.347086] Modules linked in:
[    0.347087] Preemption disabled at:
[    0.347088] [<ffffffff93acd515>] migrate_enable+0x45/0x160
[    0.347106] CPU: 2 PID: 0 Comm: swapper/2 Not tainted 6.1.19-rt8 #1-NixOS
[    0.347108] Hardware name: LENOVO 20FRS11T00/20FRS11T00, BIOS N1FET74W (1.48 ) 11/12/2020
[    0.347109] Call Trace:
[    0.347111]  <IRQ>
[    0.347113]  dump_stack_lvl+0x44/0x5c
[    0.347129]  ? migrate_enable+0x45/0x160
[    0.347131]  __schedule_bug.cold+0x80/0x8d
[    0.347134]  __schedule+0xeb4/0x12c0
[    0.347137]  ? update_load_avg+0x80/0x830
[    0.347140]  schedule_rtlock+0x1e/0x40
[    0.347143]  rtlock_slowlock_locked+0x3d1/0xfa0
[    0.347146]  ? enqueue_task_fair+0x87/0x440
[    0.347150]  rt_spin_lock+0x3f/0x60
[    0.347153]  notify_hwp_interrupt+0x7d/0x110
[    0.347156]  intel_thermal_interrupt+0x13/0x2d0
[    0.347158]  __sysvec_thermal+0x23/0x150
[    0.347175]  sysvec_thermal+0x99/0xc0
[    0.347178]  </IRQ>
[    0.347179]  <TASK>
[    0.347180]  asm_sysvec_thermal+0x16/0x20
[    0.347182] RIP: 0010:cpuidle_enter_state+0xde/0x4b0
[    0.347185] Code: 00 00 31 ff e8 23 9b a2 ff 45 84 ff 74 16 9c 58 0f 1f 40 00 f6 c4 02 0f 85 bb 03 00 00 31 ff e8 a8 91 a9 ff fb 0f 1f 44 00 00 <45> 85 f6 0f 88 e5 01 00 00 49 63 d6 48 8d 04 52 48 8d 04 82 49 8d
[    0.347187] RSP: 0000:ffffa7f680113e90 EFLAGS: 00000246
[    0.347190] RAX: ffff8d40f1700000 RBX: ffffc7f67fd00000 RCX: 0000000000000030
[    0.347191] RDX: 0000000000000002 RSI: ffffffff94a6da01 RDI: ffffffff94a79d73
[    0.347193] RBP: 0000000000000004 R08: fffffffffff0bdd3 R09: 000000002db7298a
[    0.347194] R10: 0000000000000018 R11: 00000000000001d6 R12: ffffffff951bf6c0
[    0.347195] R13: 0000000014b00af0 R14: 0000000000000004 R15: 0000000000000000
[    0.347198]  cpuidle_enter+0x29/0x40
[    0.347199]  do_idle+0x236/0x2c0
[    0.347202]  cpu_startup_entry+0x19/0x20
[    0.347204]  start_secondary+0x117/0x140
[    0.347207]  secondary_startup_64_no_verify+0xe5/0xeb
[    0.347211]  </TASK>
[    0.347214] ------------[ cut here ]------------
```
3. Rarely it fails to initialize WiFi:
```
[   16.701096] iwlwifi 0000:04:00.0: Detected Intel(R) Dual Band Wireless AC 8260, REV=0x201
...
[   17.742292] iwlwifi 0000:04:00.0: SecBoot CPU1 Status: 0x3040001, CPU2 Status: 0x0
[   17.743035] iwlwifi 0000:04:00.0: WFPM_ARC1_PD_NOTIFICATION: 0xf
[   17.743167] iwlwifi 0000:04:00.0: HPM_SECONDARY_DEVICE_STATE: 0x742
[   17.743182] iwlwifi 0000:04:00.0: WFPM_MAC_OTP_CFG7_ADDR: 0x0
[   17.743196] iwlwifi 0000:04:00.0: WFPM_MAC_OTP_CFG7_DATA: 0x0
[   17.743198] iwlwifi 0000:04:00.0: Collecting data: trigger 15 fired.
[   17.993199] iwlwifi 0000:04:00.0: Not valid error log pointer 0x00000000 for Init uCode
[   17.993326] iwlwifi 0000:04:00.0: IML/ROM dump:
[   17.993327] iwlwifi 0000:04:00.0: 0x00000000 | IML/ROM error/state
[   17.993341] iwlwifi 0000:04:00.0: 0x03040001 | IML/ROM data1
[   17.993349] iwlwifi 0000:04:00.0: Fseq Registers:
[   17.993353] iwlwifi 0000:04:00.0: 0x646BB649 | FSEQ_ERROR_CODE
[   17.993358] iwlwifi 0000:04:00.0: 0x78EF5380 | FSEQ_TOP_INIT_VERSION
[   17.993362] iwlwifi 0000:04:00.0: 0x006A279B | FSEQ_CNVIO_INIT_VERSION
[   17.993367] iwlwifi 0000:04:00.0: 0x0000A056 | FSEQ_OTP_VERSION
[   17.993371] iwlwifi 0000:04:00.0: 0xCCA159D4 | FSEQ_TOP_CONTENT_VERSION
[   17.993376] iwlwifi 0000:04:00.0: 0x789BA961 | FSEQ_ALIVE_TOKEN
[   17.993380] iwlwifi 0000:04:00.0: 0xCD841489 | FSEQ_CNVI_ID
[   17.993384] iwlwifi 0000:04:00.0: 0xE15639B2 | FSEQ_CNVR_ID
[   17.993389] iwlwifi 0000:04:00.0: 0x03000000 | CNVI_AUX_MISC_CHIP
[   17.993396] iwlwifi 0000:04:00.0: 0x0BADCAFE | CNVR_AUX_MISC_CHIP
[   17.993403] iwlwifi 0000:04:00.0: 0x0BADCAFE | CNVR_SCU_SD_REGS_SD_REG_DIG_DCDC_VTRIM
[   17.993411] iwlwifi 0000:04:00.0: 0x0BADCAFE | CNVR_SCU_SD_REGS_SD_REG_ACTIVE_VDIG_MIRROR
[   17.993414] iwlwifi 0000:04:00.0: Failed to start INIT ucode: -110
[   17.993417] iwlwifi 0000:04:00.0: Collecting data: trigger 16 fired.
```
Overall I'm fine with merging this PR as is, I don't expect rt-latest to be a safe choice. I'll try using 5.15-rt for a while to see if it is a good candidate for the default rt kernel, since 6.1 clearly is not ready yet.

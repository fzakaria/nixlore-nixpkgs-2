From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-dev (88.0.4300.0): ozone/wayland does not work
Date: Tue, 02 Feb 2021 14:33:23 +0000
Message-ID: <103049.c771676085@nixpkgs.nixlore.dev>
In-Reply-To: <103049@nixpkgs.nixlore.dev>
References: <103049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103049#issuecomment-771676085
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not able interpret the `strace` output in any meaningful way, but I was able to get some more log output:

```
~ $ google-chrome-unstable -enable-features=UseOzonePlatform -ozone-platform=wayland --enable-logging=stderr
[28761:28761:0202/152818.895689:ERROR:wayland_surface.cc(59)] Server doesn't support zwp_linux_explicit_synchronization_v1.
[28761:28855:0202/152819.002473:ERROR:object_proxy.cc(621)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[28761:28855:0202/152819.002497:WARNING:property.cc(144)] DaemonVersion: GetAndBlock: failed.
[28761:28855:0202/152819.005868:ERROR:object_proxy.cc(621)] Failed to call method: org.freedesktop.UPower.GetDisplayDevice: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[28761:28855:0202/152819.006581:ERROR:object_proxy.cc(621)] Failed to call method: org.freedesktop.UPower.EnumerateDevices: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[28799:28799:0202/152819.029017:ERROR:sandbox_linux.cc(374)] InitializeSandbox() called with multiple threads in process gpu-process.
WARNING: Kernel has no file descriptor comparison support: Function not implemented
[28761:28781:0202/152819.118377:WARNING:gpu_process_host.cc(1282)] The GPU process has crashed 1 time(s)
[28907:28907:0202/152819.275723:ERROR:sandbox_linux.cc(374)] InitializeSandbox() called with multiple threads in process gpu-process.
[28761:28781:0202/152819.282195:WARNING:gpu_process_host.cc(1002)] Reinitialized the GPU process after a crash. The reported initialization time was 152 ms
[28823:6:0202/152819.295320:ERROR:command_buffer_proxy_impl.cc(122)] ContextResult::kTransientFailure: Failed to send GpuChannelMsg_CreateCommandBuffer.
[28823:4:0202/152819.295168:WARNING:ipc_message_attachment_set.cc(49)] MessageAttachmentSet destroyed with unconsumed attachments: 0/1
WARNING: Kernel has no file descriptor comparison support: Function not implemented
[28761:28781:0202/152819.328326:WARNING:gpu_process_host.cc(1282)] The GPU process has crashed 2 time(s)
[29011:29011:0202/152819.475792:ERROR:sandbox_linux.cc(374)] InitializeSandbox() called with multiple threads in process gpu-process.
[28761:28781:0202/152819.477341:WARNING:gpu_process_host.cc(1002)] Reinitialized the GPU process after a crash. The reported initialization time was 135 ms
WARNING: Kernel has no file descriptor comparison support: Function not implemented
[28761:28781:0202/152819.534193:WARNING:gpu_process_host.cc(1282)] The GPU process has crashed 3 time(s)
[29137:29137:0202/152819.624074:ERROR:sandbox_linux.cc(374)] InitializeSandbox() called with multiple threads in process gpu-process.
[28761:28781:0202/152819.625753:WARNING:gpu_process_host.cc(1002)] Reinitialized the GPU process after a crash. The reported initialization time was 85 ms
[28824:6:0202/152819.634962:ERROR:command_buffer_proxy_impl.cc(122)] ContextResult::kTransientFailure: Failed to send GpuChannelMsg_CreateCommandBuffer.
[28824:4:0202/152819.634923:WARNING:ipc_message_attachment_set.cc(49)] MessageAttachmentSet destroyed with unconsumed attachments: 0/1
```

conincides with `journalctl -f`

```
Feb 02 15:28:19 venus kernel: chrome[28799]: segfault at 0 ip 0000000000000000 sp 00007ffecd0c99e8 error 14
Feb 02 15:28:19 venus kernel: Code: Unable to access opcode bytes at RIP 0xffffffffffffffd6.
Feb 02 15:28:19 venus kernel: Core dump to |/bin/false pipe failed
Feb 02 15:28:19 venus kernel: chrome[28907]: segfault at 0 ip 0000000000000000 sp 00007ffecd0c99e8 error 14
Feb 02 15:28:19 venus kernel: Code: Unable to access opcode bytes at RIP 0xffffffffffffffd6.
Feb 02 15:28:19 venus kernel: Core dump to |/bin/false pipe failed
Feb 02 15:28:19 venus kernel: chrome[29011]: segfault at 0 ip 0000000000000000 sp 00007ffecd0c99e8 error 14
Feb 02 15:28:19 venus kernel: Code: Unable to access opcode bytes at RIP 0xffffffffffffffd6.
Feb 02 15:28:19 venus kernel: Core dump to |/bin/false pipe failed
```

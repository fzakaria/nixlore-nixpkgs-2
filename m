From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium coredump on wayland screenshare
Date: Fri, 08 Apr 2022 08:13:30 +0000
Message-ID: <167526.c1092581806@nixpkgs.nixlore.dev>
In-Reply-To: <167526@nixpkgs.nixlore.dev>
References: <167526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167526#issuecomment-1092581806
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 Thank you for the detailed instructions!

```
Thread 43 "pipewire-main-l" received signal SIGSEGV, Segmentation fault.
[Switching to Thread 0x7fffd76d3640 (LWP 280332)]
0x000055555d199779 in webrtc::SharedScreenCastStreamPrivate::ProcessBuffer(pw_buffer*) ()
(gdb)
(gdb)
(gdb) [0408/101209.740144:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0408/101209.751527:ERROR:process_memory_range.cc(75)] read out of range
backtrace
#0  0x000055555d199779 in webrtc::SharedScreenCastStreamPrivate::ProcessBuffer(pw_buffer*) ()
#1  0x000055555d199703 in webrtc::SharedScreenCastStreamPrivate::OnStreamProcess(void*) [clone .cfi] ()
#2  0x00007fffdc6cd1c8 in do_call_process () from /nix/store/xicfwiqfn2ns564n93h3hgb7dwbhxqmh-pipewire-0.3.42-lib/lib/libpipewire-0.3.so.0
#3  0x00007fffdc307c08 in flush_items () from /nix/store/xicfwiqfn2ns564n93h3hgb7dwbhxqmh-pipewire-0.3.42-lib/lib/spa-0.2/support/libspa-support.so
#4  0x00007fffdc307a66 in source_event_func () from /nix/store/xicfwiqfn2ns564n93h3hgb7dwbhxqmh-pipewire-0.3.42-lib/lib/spa-0.2/support/libspa-support.so
#5  0x00007fffdc3085bb in loop_iterate () from /nix/store/xicfwiqfn2ns564n93h3hgb7dwbhxqmh-pipewire-0.3.42-lib/lib/spa-0.2/support/libspa-support.so
#6  0x00007fffdc6db15a in do_loop () from /nix/store/xicfwiqfn2ns564n93h3hgb7dwbhxqmh-pipewire-0.3.42-lib/lib/libpipewire-0.3.so.0
#7  0x00007ffff7fa5d40 in start_thread () from /nix/store/rxjh6jxg7ksisbcxl0cjwcff5iprpdfz-glibc-2.33-123/lib/libpthread.so.0
#8  0x00007ffff6f4203f in clone () from /nix/store/rxjh6jxg7ksisbcxl0cjwcff5iprpdfz-glibc-2.33-123/lib/libc.so.6
```

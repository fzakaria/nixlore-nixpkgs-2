From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pure Data crashes when attempting to connect to Jack via Pipewire
Date: Sun, 11 Apr 2021 16:38:06 +0000
Message-ID: <118835.c817335557@nixpkgs.nixlore.dev>
In-Reply-To: <118835@nixpkgs.nixlore.dev>
References: <118835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118835#issuecomment-817335557
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to try and gain a little more context on what's going on, I've rebuilt the `puredata` package locally with the `--enable-debug` configure flag. Unfortunately this doesn't provide much more info when the crash occurs, so I thought I'd try `gdb`.

Using `gdb`, I attached to the running `.pd-wrapped` process. I set a breakpoint with `catch signal 6` in order to catch the process in the state where SIGABRT is raised. I then selected "Media > jack" in the GUI and gdb immediately caught it. Here's where the signal is caught, and the `backtrace` at that moment in execution:

```gdb
Thread 1 ".pd-wrapped" hit Catchpoint 1 (signal SIGABRT), 0x00007f3814dfa33a in raise () from /nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40/lib/libc.so.6
(gdb) backtrace
#0  0x00007f3814dfa33a in raise () from /nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40/lib/libc.so.6
#1  0x00007f3814de4523 in abort () from /nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40/lib/libc.so.6
#2  0x00007f3814e3a958 in __libc_message () from /nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40/lib/libc.so.6
#3  0x00007f3814ec82c2 in __fortify_fail () from /nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40/lib/libc.so.6
#4  0x00007f3814ec82a0 in __stack_chk_fail () from /nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40/lib/libc.so.6
#5  0x00000000004f0bb3 in jack_get_clients ()
#6  0x00000000004f125a in jack_open_audio ()
#7  0x000000000049e39c in sys_reopen_audio ()
#8  0x000000000049f487 in glob_audio_setapi ()
#9  0x0000000000498048 in pd_typedmess ()
#10 0x00000000004918a3 in binbuf_eval ()
#11 0x00000000004a28d3 in socketreceiver_read ()
#12 0x00000000004a1bb0 in sys_domicrosleep ()
#13 0x00000000004a349f in sys_pollgui ()
#14 0x000000000049d0a3 in m_pollingscheduler ()
#15 0x000000000049d268 in m_mainloop ()
#16 0x00000000004a6273 in sys_main ()
#17 0x00000000004170a2 in main ()
```

This seems to imply something is going wrong when pd attempts to build a list of jack clients in [this function](https://github.com/pure-data/pure-data/blob/master/src/s_audio_jack.c#L190-L256). The purpose of this function appears to populate the list of `jack_client_names` by iterating through the list of ports produced by `jack_get_ports`.

The first thing that jumps out to me in this function is that it seems to assume a jack client name cannot be longer than 100 `char`s long (see [here](https://github.com/pure-data/pure-data/blob/master/src/s_audio_jack.c#L206)). My Dell XPS 9310 appear to have some pretty huge client names, as shown in this graph:

![qjackctl-graph](https://user-images.githubusercontent.com/4587373/114312862-7b85dc00-9af4-11eb-87d0-be8c1ed46d20.png)

Indeed, the name of the bottom left audio node is:

```
Tiger Lake-LP Smart Sound Technology Audio Controller Headset Mono Microphone + Headphones Stereo Microphone
```

which is 108 bytes long. @jansol this could also explain why I see the error, but you do not.

I'll try recompile Pure Data with a larger name size limit to see if this helps, though I wouldn't be surprised if there are more places through the code base where magical/assumed size limits like this are used...

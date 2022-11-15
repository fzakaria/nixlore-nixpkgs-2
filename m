From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start chromium without `--use-gl=desktop` on raspberry pi 3 (aarch64): `ContextResult::kTransientFailure: Failed to send GpuControl.CreateCommandBuffer. `
Date: Tue, 15 Nov 2022 08:45:47 +0000
Message-ID: <200497.c1314978102@nixpkgs.nixlore.dev>
In-Reply-To: <200497@nixpkgs.nixlore.dev>
References: <200497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200497#issuecomment-1314978102
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To see if it's specific to the raspberry pi or to any Aarch device I tried to run it inside a VM with qemu (make sure to manually edit the run script to run `qemu` from the host and not the aarch version of qemu to avoid nested emulation as discussed here https://discourse.nixos.org/t/run-nixos-aarch64-vm-on-x86-fails-even-with-binfmt/23124/4  Aarch emulation is still slow, like 8mn to start the OS, 1mn to start chromium, but at least if "works"). I do get an error with the same white screen… but the error is different :
```
[ERROR:process_memory.cc(41)] short read
[ERROR:process_reader_linux.cc(540)] no module mappings 0xffff7d79f000
…
```

![image](https://user-images.githubusercontent.com/2164118/201869016-6a2badda-1554-4595-aee6-dd3e773c9d66.png)

![image](https://user-images.githubusercontent.com/2164118/201868434-23eead0f-4ccd-40fe-a0d0-bdf8e650d89b.png)

Moreover using `--use-gl=desktop` gives the same error this time.

However other programs seems to suffer from a similar error as initially reported. If I run journalctl I see some errors for `.lxqt-config-mo`:

![image](https://user-images.githubusercontent.com/2164118/201870662-fee634fd-b98c-49df-91c2-9ba5c295a75c.png)

![image](https://user-images.githubusercontent.com/2164118/201870850-c98c575d-c613-42e9-b825-385bfb03e5c8.png)

but the error is not exactly the same (except that it did a core dump) so I'm not sure if it's related.

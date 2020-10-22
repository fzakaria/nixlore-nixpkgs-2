From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia driver is not ready for Linux 5.9
Date: Thu, 22 Oct 2020 06:39:11 +0000
Message-ID: <101259.c714267664@nixpkgs.nixlore.dev>
In-Reply-To: <101259@nixpkgs.nixlore.dev>
References: <101259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101259#issuecomment-714267664
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed you are right!

Here's more tests I did this morning:

After update, but still on kernel 5.8x, neither nvidia *nor intel* opengl work:

-  running `alacritty`:

```
Created log file at "/tmp/Alacritty-2026.log"
[2020-10-22 09:15:18.750448293] [ERROR] Alacritty encountered an unrecoverable error:

        Error creating GL context; Received multiple errors. Errors: `[OsError("eglInitialize failed"), OsError("GL context creation failed")]`
```

- running `nvidia-smi`:

```
Failed to initialize NVML: Driver/library version mismatch
```

## Rebooting to new kernel 5.9

- alacritty still does not start, **unless** I wrap it in nvidia-offload.

- nvidia-smi runs correctly:

```
Thu Oct 22 09:16:10 2020       
+-----------------------------------------------------------------------------+
| NVIDIA-SMI 455.28       Driver Version: 455.28       CUDA Version: 11.1     |
|-------------------------------+----------------------+----------------------+
| GPU  Name        Persistence-M| Bus-Id        Disp.A | Volatile Uncorr. ECC |
| Fan  Temp  Perf  Pwr:Usage/Cap|         Memory-Usage | GPU-Util  Compute M. |
|                               |                      |               MIG M. |
|===============================+======================+======================|
|   0  Quadro T1000        Off  | 00000000:01:00.0 Off |                  N/A |
| N/A   48C    P8     2W /  N/A |      4MiB /  3914MiB |      0%      Default |
|                               |                      |                  N/A |
+-------------------------------+----------------------+----------------------+
                                                                               
+-----------------------------------------------------------------------------+
| Processes:                                                                  |
|  GPU   GI   CI        PID   Type   Process name                  GPU Memory |
|        ID   ID                                                   Usage      |
|=============================================================================|
|    0   N/A  N/A      1464      G   ...-xorg-server-1.20.8/bin/X        4MiB |
+-----------------------------------------------------------------------------+
```

So, actually, *it seems that my Intel GPU's OpenGL is not working anymore after the upgrade*.

My configuration has only "nvidia" as  xserver videoDrivers:

```
services.xserver.videoDrivers = ["nvidia"];
```

But, everything worked fine before the upgrade.

From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocl-icd: fix ICD vendor path for NixOS
Date: Tue, 09 Nov 2021 20:28:15 +0000
Message-ID: <145150.c964511459@nixpkgs.nixlore.dev>
In-Reply-To: <145150@nixpkgs.nixlore.dev>
References: <145150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145150#issuecomment-964511459
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work for me. I have rebuild my entire system on this commit. But still when I run `clinfo` in a nix-shell it returns no devices:

```
λ nix-shell -p clinfo --run "clinfo"
Number of platforms                               0
```
A strace show it still looks in the wrong directory:

```
openat(AT_FDCWD, "/etc/OpenCL/vendors", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
```

My `opengl.extraPackages` looks like this:

```
  hardware.opengl.extraPackages = with pkgs; [
    vaapiIntel
    vaapiVdpau
    libvdpau-va-gl
    intel-media-driver
    intel-compute-runtime
    ocl-icd
  ];
```

Is there something I'm missing here? I only use the Intel platform.

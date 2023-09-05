From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Tue, 05 Sep 2023 07:08:39 +0000
Message-ID: <253218.c1706060714@nixpkgs.nixlore.dev>
In-Reply-To: <253218@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#issuecomment-1706060714
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there are some valid concerns from @getchoo further up (https://github.com/NixOS/nixpkgs/pull/253218#issuecomment-1705649731), that haven't been addressed yet.

- This would seemingly break the game for GNOME Wayland users with NVIDIA hardware https://github.com/NixOS/nixpkgs/pull/243950#issuecomment-1638743704
- Significant wrapper slowdown 

I tested this on my workstation (Ryzen 9 3900X, DDR4-3200 CL16-18-18-38, Samsung SSD 970 EVO):

With C-based wrapper:

```
1693897300.710495 execve("result/bin/prismlauncher", ["result/bin/prismlauncher"], 0x7ffe38fc2920 /* 156 vars */) = 0
1693897300.711167 execve("/nix/store/0i0vkaax1iy3jm6l0kxiwynywnnm9gbh-prismlauncher-7.2/bin/.prismlauncher-wrapped", ["result/bin/prismlauncher"], 0x18c62a0 /* 157 vars */) = 0
```
about 0.65ms

With Shell-based wrapper:

```
1693897393.170955 execve("result/bin/prismlauncher", ["result/bin/prismlauncher"], 0x7fff5ec32c40 /* 156 vars */) = 0
1693897393.175541 execve("/nix/store/df475fvx0ighrv2vsqgm6hc19nh1b4lb-prismlauncher-7.2/bin/.prismlauncher-wrapped", ["result/bin/prismlauncher"], 0x1f2d010 /* 157 vars */) = 0
```

about 4.6ms

To replicate this, you can run `strace -ttto strace.log --trace execve result/bin/prismlauncher` and measure the time between the `execve` syscalls

From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam crashes amdgpu with mesa 20.0.8
Date: Sat, 11 Jul 2020 13:50:58 +0000
Message-ID: <92807.c657065751@nixpkgs.nixlore.dev>
In-Reply-To: <92807@nixpkgs.nixlore.dev>
References: <92807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92807#issuecomment-657065751
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm not sure if related, but while steam starts, I also get a similar error when trying to launch anything that uses vulkan (so basically any thing that runs on proton). Steam itself works fine, as do any games that use OpenGL for rendering (forcing the OpenGL-based WineD3D makes other games run too, but is not a feasible workaround for performance reasons). With mesa 20.0.8 it corrupts the screen and messes up the X session (cursor moves, no interaction possible) but switching to a different console works and I can kill the X session from there to recover. With mesa 20.1.3 vulkan applications simply crash. Trying to run a vulkan triangle tutorial I get this in stdout:
```
ac_rtld error: !part->elf
ELF error: (null)
Segmentation fault (core dumped)
```
and dmesg has these lines:
```
triangle[4080]: segfault at d4 ip 00007fd5ad3a8d36 sp 00007fff9c4a2f40 error 4 in libvulkan_radeon.so[7fd5ad311000+3e6000]
Code: 4c 8b a3 68 04 00 00 31 f6 31 ff 4d 8b 95 50 1e 00 00 48 8d 8b 40 04 00 00 c7 83 c0 05 00 00 00 b9 00 00 4c 8d 83 70 04 00 00 <41> 0f b6 84 24 d4 00 00 00 41 b9 00 01 00 00 08 83 38 04 00 00 58
```
EDIT: Radeon RX5700XT here as well

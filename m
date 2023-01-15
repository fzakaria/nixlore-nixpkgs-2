From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: fix broken interpreter after recent update
Date: Sun, 15 Jan 2023 22:08:56 +0000
Message-ID: <209844.c1383265997@nixpkgs.nixlore.dev>
In-Reply-To: <209844@nixpkgs.nixlore.dev>
References: <209844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209844#issuecomment-1383265997
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
> ldd $(which gitkraken)
	linux-vdso.so.1 (0x00007fffe3b8c000)
	libc.so.6 => /nix/store/ayfr5l52xkqqjn3n4h9jfacgnchz1z7s-glibc-2.35-224/lib/libc.so.6 (0x00007f37be686000)
	/nix/store/ayfr5l52xkqqjn3n4h9jfacgnchz1z7s-glibc-2.35-224/lib/ld-linux-x86-64.so.2 => /nix/store/ayfr5l52xkqqjn3n4h9jfacgnchz1z7s-glibc-2.35-224/lib64/ld-linux-x86-64.so.2 (0x00007f37be891000)

> file $(which gitkraken)
/run/current-system/sw/bin/gitkraken: symbolic link to /nix/store/zkcn5hb5xf5gfkffg5yg0j4918a8cq47-gitkraken-9.0.0/bin/gitkraken
```

`strace -f gitkraken`
[trace.txt](https://github.com/NixOS/nixpkgs/files/10421372/trace.txt)

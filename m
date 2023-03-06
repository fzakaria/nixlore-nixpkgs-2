From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sgdisk crashes with segmentation fault, can't create partition in GNOME Disks
Date: Mon, 06 Mar 2023 14:26:56 +0000
Message-ID: <219775.c1456237838@nixpkgs.nixlore.dev>
In-Reply-To: <219775@nixpkgs.nixlore.dev>
References: <219775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219775#issuecomment-1456237838
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `gptfdisk` bug, `sgdisk --version` just crashes:

```gdb backtrace
#0  __strlen_avx2 () at ../sysdeps/x86_64/multiarch/strlen-avx2.S:74
#1  0x00007fe7bb29b6c2 in __GI___strdup (s=0x0) at strdup.c:41
#2  0x000000000041e07c in GPTDataCL::DoOptions(int, char**) ()
#3  0x00000000004046fb in main ()
```

cc @ehmry

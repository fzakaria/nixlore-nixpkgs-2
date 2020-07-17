From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profiles/base: adding ifenslave
Date: Fri, 17 Jul 2020 13:31:25 +0000
Message-ID: <93346.c660108733@nixpkgs.nixlore.dev>
In-Reply-To: <93346@nixpkgs.nixlore.dev>
References: <93346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93346#issuecomment-660108733
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is indeed very small and only impacting the install media, I think it looks okay to me:

```
[nix-shell:~/Downloads/thinking-intensifies]$ ldd /nix/store/vga49x750d5hljxrblib1rza8k9fb1ix-ifenslave-1.1.0/bin/ifenslave
	linux-vdso.so.1 (0x00007ffcc79d5000)
	libc.so.6 => /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/libc.so.6 (0x00007fbf12737000)
	/nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/ld-linux-x86-64.so.2 => /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib64/ld-linux-x86-64.so.2 (0x00007fbf128f8000)

[nix-shell:~/Downloads/thinking-intensifies]$ nix-store --query --requisites /nix/store/vga49x750d5hljxrblib1rza8k9fb1ix-ifenslave-1.1.0/bin/ifenslave
/nix/store/mxaxvp33wg9sim8qh2kkw041v492bvxj-libunistring-0.9.10
/nix/store/hjng28vbd73qq9iz9j8r397x19aa8fp9-libidn2-2.3.0
/nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30
/nix/store/vga49x750d5hljxrblib1rza8k9fb1ix-ifenslave-1.1.0
```

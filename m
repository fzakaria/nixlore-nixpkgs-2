From: "osresearch" <osresearch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musl: Trivial binaries built with musl will fault on nixos
Date: Mon, 10 Oct 2022 13:19:35 +0000
Message-ID: <94228.c1273302692@nixpkgs.nixlore.dev>
In-Reply-To: <94228@nixpkgs.nixlore.dev>
References: <94228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94228#issuecomment-1273302692
X-GitHub-Login: osresearch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also seems to cause the normal `gcc` to link against musl libc by appending `-L/nix/store/...-musl-1.2.3/lib` to the command line?
```
nix-shell -p musl  --run 'echo "int main(void) { return 0; }" | gcc -xc - && ./a.out'
/tmp/nix-shell-24816-0/rc: line 3: 25571 Segmentation fault      (core dumped) ./a.out
```
```
% ldd a.out
	linux-vdso.so.1 (0x00007ffd07dd6000)
	libc.so => /nix/store/wjbx7jlcd7wxhgpp1ck4l14h30ijc2h3-musl-1.2.3/lib/libc.so (0x00007fb8203c0000)
```

My expectation was that `gcc` would produce glibc binaries and `musl-gcc` would wrap it so that the musl `libc` would be linked.

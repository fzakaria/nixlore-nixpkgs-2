From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.go gccgo bootstrap
Date: Wed, 04 Jan 2023 13:50:55 +0000
Message-ID: <207681.c1370953765@nixpkgs.nixlore.dev>
In-Reply-To: <207681@nixpkgs.nixlore.dev>
References: <207681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207681#issuecomment-1370953765
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are probably using the wrong ldd

```

[yuka@yuyu:~/proj/nixpkgs]$ nix build .#pkgsMusl.go_1_20 -o go

[yuka@yuyu:~/proj/nixpkgs]$ ldd go/bin/go
go/bin/go: error while loading shared libraries: /nix/store/ayfr5l52xkqqjn3n4h9jfacgnchz1z7s-glibc-2.35-224/lib/libc.so: invalid ELF header

[yuka@yuyu:~/proj/nixpkgs]$ readlink $(which ldd)
/nix/store/s7ip867mrpnnjlppbnxlcsq10gv13x2x-glibc-2.35-224-bin/bin/ldd

[yuka@yuyu:~/proj/nixpkgs]$ nix build .#musl

[yuka@yuyu:~/proj/nixpkgs]$ result/bin/ldd go/bin/go
	/nix/store/w47181p6h6vchwq98yqk9sc3z4s9pxvq-musl-1.2.3/lib/ld-musl-x86_64.so.1 (0x7fb7f5f2e000)
	libc.so => /nix/store/w47181p6h6vchwq98yqk9sc3z4s9pxvq-musl-1.2.3/lib/ld-musl-x86_64.so.1 (0x7fb7f5f2e000)

[yuka@yuyu:~/proj/nixpkgs]$

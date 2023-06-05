From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: allow mostly-static builds targeting Darwin
Date: Mon, 05 Jun 2023 00:35:01 +0000
Message-ID: <214611.c1575870914@nixpkgs.nixlore.dev>
In-Reply-To: <214611@nixpkgs.nixlore.dev>
References: <214611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214611#issuecomment-1575870914
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fixing `nixStatic` on darwin, and that's how `pkgsStatic` works on darwin currently:

```
$ otool -L /nix/store/rpyh2k1kcp01gj2k3nicllrxmp2jhhhf-nix-static-aarch64-apple-darwin-2.13.3/bin/nix
/nix/store/rpyh2k1kcp01gj2k3nicllrxmp2jhhhf-nix-static-aarch64-apple-darwin-2.13.3/bin/nix:
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.60.1)
	/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation (compatibility version 150.0.0, current version 1770.255.0)
$ otool -L /run/current-system/sw/bin/nix
/run/current-system/sw/bin/nix:
	/nix/store/jr79z629fzph2pmskn5ay9b0s4zwjqhw-libsodium-1.0.18/lib/libsodium.23.dylib (compatibility version 27.0.0, current version 27.0.0)
	/nix/store/ncz3w3a24ivylxhc8njy0jybhrf4ygzi-editline-1.17.1/lib/libeditline.1.dylib (compatibility version 2.0.0, current version 2.2.0)
	/nix/store/206349alakwa2dk3sw9c6kjd1z11v7nx-lowdown-1.0.0-lib/lib/liblowdown.1.dylib (compatibility version 0.0.0, current version 0.0.0)
	/nix/store/y4cxibf59qzabp1bmvvm7qsp59b9gsng-nix-2.11.1/lib/libnixexpr.dylib (compatibility version 0.0.0, current version 0.0.0)
	/nix/store/yhlp33586jb3a2dbnlx40qkq6pmvfhj5-boehm-gc-8.2.2/lib/libgc.1.dylib (compatibility version 7.0.0, current version 7.1.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.60.1)
	/nix/store/y4cxibf59qzabp1bmvvm7qsp59b9gsng-nix-2.11.1/lib/libnixmain.dylib (compatibility version 0.0.0, current version 0.0.0)
	/nix/store/y4cxibf59qzabp1bmvvm7qsp59b9gsng-nix-2.11.1/lib/libnixfetchers.dylib (compatibility version 0.0.0, current version 0.0.0)
	/nix/store/y4cxibf59qzabp1bmvvm7qsp59b9gsng-nix-2.11.1/lib/libnixstore.dylib (compatibility version 0.0.0, current version 0.0.0)
	/nix/store/y4cxibf59qzabp1bmvvm7qsp59b9gsng-nix-2.11.1/lib/libnixutil.dylib (compatibility version 0.0.0, current version 0.0.0)
	/nix/store/y4cxibf59qzabp1bmvvm7qsp59b9gsng-nix-2.11.1/lib/libnixcmd.dylib (compatibility version 0.0.0, current version 0.0.0)
	/nix/store/rdn99pvs6krf6fbd20a1b1m93pzjm485-libcxxabi-11.1.0/lib/libc++abi.1.dylib (compatibility version 1.0.0, current version 1.0.0)
	/nix/store/h321ql04pxlnxhswx7zaglidpiaf9gdm-libcxx-11.1.0/lib/libc++.1.0.dylib (compatibility version 1.0.0, current version 1.0.0)
```

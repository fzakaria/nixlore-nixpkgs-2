From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: swift on nixos can't compile hello world: error: undefined reference to '__dso_handle'
Date: Tue, 11 Jul 2023 06:46:02 +0000
Message-ID: <242779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242779
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm trying swift on NixOS for the first time but I get a linker error. I imagine it's reported elsewhere, but I didn't find this specific error searching open issues or the discourse, so I thought I'd post.

I know swift is mostly MacOS focused, but should this be expected to work?

### Steps To Reproduce

```
$ nix shell github:nixos/nixpkgs#swift -c bash -c "echo 'print(\"hello from swift\")' > hello.swift; swiftc hello.swift"
[0/1 built, 1/56/58 copied (2350.9/2640.2 MiB), 444.1/494.1 MiB DL] fetching swift-5.8 from http
error: link command failed with exit code 1 (use -v to see invocation)
/nix/store/zkjq96ik8cbv6ijh1lylnkk2bni9qvas-binutils-2.40/bin/ld.gold: error: cannot open Scrt1.o: No such file or directory
/nix/store/zkjq96ik8cbv6ijh1lylnkk2bni9qvas-binutils-2.40/bin/ld.gold: error: cannot open crti.o: No such file or directory
/nix/store/zkjq96ik8cbv6ijh1lylnkk2bni9qvas-binutils-2.40/bin/ld.gold: error: cannot open crtbeginS.o: No such file or directory
/nix/store/zkjq96ik8cbv6ijh1lylnkk2bni9qvas-binutils-2.40/bin/ld.gold: error: cannot open crtendS.o: No such file or directory
/nix/store/zkjq96ik8cbv6ijh1lylnkk2bni9qvas-binutils-2.40/bin/ld.gold: error: cannot open crtn.o: No such file or directory
/nix/store/w10qql6406k4g3rbpp8m9nziwsqqh1pv-swift-5.8-lib/lib/swift/linux/x86_64/swiftrt.o:function swift_image_constructor(): error: undefined reference to '__dso_handle'
```

### Expected behavior

I think the above should compile without errors.

### Additional context

I tried adding a few different linkers to my nix shell, using `nix-locate` to find some packages containing the above files (like `crtendS.o`) and including them in my nix shell, no luck.

I see few posts about swift on NixOS on the discourse, so I suspect it may just not be common to use on non-Darwin?

### Notify maintainers

@dtzWill @trepetti @dduan @trundle @stephank

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.36, NixOS, 23.05 (Stoat), 23.05.20230709.8df7a67`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `""`
 - channels(n8henrie): `""`
 - nixpkgs: `/nix/store/qwg77kl125qzjzv9lklfcv48x9jhb0hz-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242779

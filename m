From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swift on nixos can't compile hello world: error: undefined reference to '__dso_handle'
Date: Mon, 25 Sep 2023 17:35:02 +0000
Message-ID: <242779.c1734187831@nixpkgs.nixlore.dev>
In-Reply-To: <242779@nixpkgs.nixlore.dev>
References: <242779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242779#issuecomment-1734187831
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly I can run this just fine:
```console
$ nix shell github:nixos/nixpkgs#swift -c swift - <<<'let name = "n8henrie"; print("hello \(name)")'
hello n8henrie
```
but I get the error with:
```console
$ nix shell github:nixos/nixpkgs#swift -c swiftc - <<<'let name = "n8henrie"; print("hello \(name)")' && ./main
./main: error while loading shared libraries: libdispatch.so: cannot open shared object file: No such file or directory
```
Using the topmost example [straight from the manual](https://nixos.org/manual/nixpkgs/stable/#swift) doesn't even compile (at least on x86 NixOS):
```console
$ nix-shell -p swift --run 'swiftc -' <<< 'print("Hello world!")'
error: link command failed with exit code 1 (use -v to see invocation)
/nix/store/zkjq96ik8cbv6ijh1lylnkk2bni9qvas-binutils-2.40/bin/ld.gold: error: cannot open Scrt1.o: No such file or directory
/nix/store/zkjq96ik8cbv6ijh1lylnkk2bni9qvas-binutils-2.40/bin/ld.gold: error: cannot open crti.o: No such file or directory
/nix/store/zkjq96ik8cbv6ijh1lylnkk2bni9qvas-binutils-2.40/bin/ld.gold: error: cannot open crtbeginS.o: No such file or directory
/nix/store/zkjq96ik8cbv6ijh1lylnkk2bni9qvas-binutils-2.40/bin/ld.gold: error: cannot open crtendS.o: No such file or directory
/nix/store/zkjq96ik8cbv6ijh1lylnkk2bni9qvas-binutils-2.40/bin/ld.gold: error: cannot open crtn.o: No such file or directory
/nix/store/65f8bphn3caiqykr15nsy8xnikb3b7lk-swift-5.8-lib/lib/swift/linux/x86_64/swiftrt.o:function swift_image_constructor(): error: undefined reference to '__dso_handle'
clang-15: error: linker command failed with exit code 1 (use -v to see invocation)
```
> I can also confirm that using the swift derivation in 0218941

@donn is correct, changing nothing but the nixpkgs version:
```console
$ nix-shell \
    -I nixpkgs=flake:github:nixos/nixpkgs/0218941ea68b4c625533bead7bbb94ccce52dceb \
    -p swift --run 'swiftc -' <<< 'print("Hello world!")'
$ ./main 
Hello world!
```
Will try running a bisect.

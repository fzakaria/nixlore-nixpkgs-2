From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qc: 0.4.0 -> 0.5.0
Date: Sun, 25 Jun 2023 15:19:35 +0000
Message-ID: <238773.c1606130518@nixpkgs.nixlore.dev>
In-Reply-To: <238773@nixpkgs.nixlore.dev>
References: <238773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238773#issuecomment-1606130518
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest I don't know what's causing this,

I noticed that when building it with the completions nix throws an error:
```
this derivation will be built:
  /nix/store/w1lgavyxdjcpvkhnzfh9m4s2qyzaa03s-qc-0.5.0.drv
building '/nix/store/w1lgavyxdjcpvkhnzfh9m4s2qyzaa03s-qc-0.5.0.drv'...
unpacking sources
unpacking source archive /nix/store/7h1wklygpbki8h7m1zg6hra1j937an6z-source
source root is source
patching sources
configuring
building
Building subPackage ./.
installing
cannot create directory: mkdir /homeless-shelter: permission deniedcannot create directory: mkdir /homeless-shelter: permission deniedcannot create directory: mkdir /homeless-shelter: permission denied@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ppxw54psqbrg6xiascsrv1bkhrwgb757-qc-0.5.0
shrinking /nix/store/ppxw54psqbrg6xiascsrv1bkhrwgb757-qc-0.5.0/bin/qc
checking for references to /build/ in /nix/store/ppxw54psqbrg6xiascsrv1bkhrwgb757-qc-0.5.0...
patching script interpreter paths in /nix/store/ppxw54psqbrg6xiascsrv1bkhrwgb757-qc-0.5.0
stripping (with command strip and flags -S -p) in  /nix/store/ppxw54psqbrg6xiascsrv1bkhrwgb757-qc-0.5.0/bin
/nix/store/ppxw54psqbrg6xiascsrv1bkhrwgb757-qc-0.5.0
```
> cannot create directory: mkdir /homeless-shelter: permission deniedcannot create directory: mkdir /homeless-shelter: permission deniedcannot create directory: mkdir /homeless-shelter: permission denied@nix { "action": "setPhase", "phase": "fixupPhase" }

that doesn't happen when I comment out these lines:
```nix
  postInstall = ''
    installShellCompletion --cmd qc \
      --bash <($out/bin/qc completion bash) \
      --fish <($out/bin/qc completion fish) \
      --zsh <($out/bin/qc completion zsh)
  '';
```
so I'm guessing it's some kind of permission error since running `cat <(./result/bin/qc completion bash)` after the build works as expected and the `<()` syntax generates a file in `/proc/self/fd/*` which it might not be able to write and that would explain the empyt files, I just don't really get why it works in other instances.

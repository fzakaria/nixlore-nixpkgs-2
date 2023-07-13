From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterbird: 102.8.0-bb30 -> 102.12.0-bb37
Date: Thu, 13 Jul 2023 11:29:37 +0000
Message-ID: <241560.c1634079667@nixpkgs.nixlore.dev>
In-Reply-To: <241560@nixpkgs.nixlore.dev>
References: <241560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241560#issuecomment-1634079667
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix log /nix/store/a77ki5sdw7aqplzvpkdnjn6ciql0ylpb-betterbird-unwrapped-102.12.0.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/a77ki5sdw7aqplzvpkdnjn6ciql0ylpb-betterbird-unwrapped-102.12.0.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/p1waky96ksydn57a71vgazwvhf5khiq7-thunderbird-102.12.0.source.tar.xz
source root is thunderbird-102.12.0
setting SOURCE_DATE_EPOCH to timestamp 1685848158 of file thunderbird-102.12.0/sourcestamp.txt
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/3qgdrdf8faarkk1q2l3xmnqpkaw37n4q-avoid-redefinition.patch?id=2f620d205ed0f9072bbd7714b5ec1b7bf6911c12
patching file dom/media/webrtc/transport/third_party/nICEr/src/stun/addrs-netlink.c
applying patch /nix/store/11g7gcb3cls6znviazm4553w6ns04sbz-bindgen.patch?id=4c4b0c01c808657fffc5b796c56108c57301b28f
patching file third_party/rust/bindgen/.cargo-checksum.json
patching file third_party/rust/bindgen/src/clang.rs
patching file third_party/rust/bindgen/src/ir/comp.rs
patching file third_party/rust/bindgen/src/ir/ty.rs
patching file third_party/rust/bindgen/src/ir/var.rs
applying patch /nix/store/i1132bnafs0grmj0mnmsmcg65dhcz83g-mp4parse-rust-170.patch
patching file third_party/rust/mp4parse/.cargo-checksum.json
patching file third_party/rust/mp4parse/src/lib.rs
applying patch /nix/store/2x0h67cqxa7bnffb63q2scly64rb2nlp-env_var_for_system_dir-ff86.patch
patching file toolkit/xre/nsXREDirProvider.cpp
Hunk #2 succeeded at 294 (offset -12 lines).
applying patch /nix/store/7zf2qf5fkyb5pv9yzg89a9rzrcffhzaw-no-buildconfig-ffx96.patch
patching file docshell/base/nsAboutRedirector.cpp
Hunk #1 succeeded at 73 (offset 7 lines).
patching file toolkit/content/jar.mn
applying patch /nix/store/0w4k77gky1ffyawxfch5s8bbxhriklwy-no-buildconfig-115.patch
patching file comm/mail/base/jar.mn
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file comm/mail/base/jar.mn.rej
```

This seems to have broken Betterbird on unstable? If I revert the commit it starts building the old version (which I canceled) as I don't have enough resources. Using the version from stable via overlay works for me.

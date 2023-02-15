From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenvAdapters: add useMoldLinker
Date: Wed, 15 Feb 2023 20:17:57 +0000
Message-ID: <216383.c1431974597@nixpkgs.nixlore.dev>
In-Reply-To: <216383@nixpkgs.nixlore.dev>
References: <216383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216383#issuecomment-1431974597
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They install a ld in libexec

https://github.com/rui314/mold/blob/main/CMakeLists.txt#L453

```
$ tree result
result
├── bin
│   ├── ld.mold -> mold
│   └── mold
├── lib
│   └── mold
│       └── mold-wrapper.so
├── libexec
│   └── mold
│       └── ld -> ../../bin/mold
└── share
    ├── doc
    │   └── mold
    │       └── LICENSE
    └── man
        └── man1
            ├── ld.mold.1.gz -> mold.1.gz
            └── mold.1.gz
```

perhaps we could just add a `ld` in bin

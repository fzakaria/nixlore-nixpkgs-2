From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.jinja2: don't build offline documentation by default
Date: Sun, 30 Apr 2023 22:56:50 +0000
Message-ID: <229097.c1529158861@nixpkgs.nixlore.dev>
In-Reply-To: <229097@nixpkgs.nixlore.dev>
References: <229097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229097#issuecomment-1529158861
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Content of `jinja2.out` with `enableDocumentation` is almost empty:

```
> tree ./result/
./result/
├── lib
│   └── python3.10
│       └── site-packages
└── nix-support
    └── propagated-build-inputs

4 directories, 1 file
```

That is embarrassing that I missed it, but at least narrows search area. Rebuilding jinja2 is pain, though.

UPD: Okay, if I skip building documentation of sphinx-issues, development loop won't include rebuilding GHC. Good.

UPD: This is probably not good:

```
++ /nix/store/6jx4nc20v3cfphlbypqid30q41i5vh5x-python3-3.10.11/bin/python3.10 -m pip install ./Jinja2-3.1.2-py3-none-any.whl --no-index --no-warn->
Processing ./Jinja2-3.1.2-py3-none-any.whl
Requirement already satisfied: MarkupSafe>=2.0 in /nix/store/099c7bfs0759rg6dcdk2w4r65sfrvf37-python3.10-markupsafe-2.1.2/lib/python3.10/site-pack>
Jinja2 is already installed with the same version as the provided wheel. Use --force-reinstall to force an installation of the wheel.
```

UPD: Makes sense. Since sphinx, with its own version of jinja2 is in scope, technically jinja2 is already installed on same version, right.

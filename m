From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.lablgtk3: propagate gtk3
Date: Fri, 21 Aug 2020 02:10:17 +0000
Message-ID: <95849.c677998060@nixpkgs.nixlore.dev>
In-Reply-To: <95849@nixpkgs.nixlore.dev>
References: <95849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95849#issuecomment-677998060
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the PR to propagate gtk3.

Also, I noticed `ocamlgraph` places its binaries incorrectly, I'm going to fix it in another PR
```
$ lsd $(nix-build -A ocamlPackages.ocamlgraph)
🗁 l4fpbhclpnh37w96kr2kna631wlw0cyp-ocamlgraph-1.8.8
├── 🗁 lib
│  └── 🗁 ocaml
│     └── 🗁 4.10.0
│        └── 🗁 site-lib
│           └── 🗁 ocamlgraph
│              ├── 🗋 builder.mli
│              ⋮
│              ├── 🗋 xDot.mli
│              └── 🗋 xDotDraw.mli
└── 🗁 nix
   └── 🗁 store
      └── 🗁 l4fpbhclpnh37w96kr2kna631wlw0cyp-ocamlgraph-1.8.8
         └── 🗁 bin
            ├── 🗋 graph-editor
            ├── 🗋 graph-editor.byte
            ├── 🗋 graph-editor.opt
            ├── 🗋 graph-viewer
            ├── 🗋 graph-viewer.byte
            └── 🗋 graph-viewer.opt
```

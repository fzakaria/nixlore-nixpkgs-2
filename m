From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa.drivers: Convert hard links to symlinks
Date: Fri, 18 Feb 2022 20:25:16 +0000
Message-ID: <160267.c1045134258@nixpkgs.nixlore.dev>
In-Reply-To: <160267@nixpkgs.nixlore.dev>
References: <160267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160267#issuecomment-1045134258
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# Before
$ nix path-info "/nix/store/vv0d3wv4fd8902y7dbyh8gxsp4zw8f2z-mesa-21.3.5-drivers" --json | jq'.[] | .narSize' | numfmt --to=iec-i --suffix=B
540MiB
# After
$ nix path-info "/nix/store/kqq8idpf2s171mrhjb69iqhbl1i5awhg-mesa-21.3.5-drivers" --json | jq'.[] | .narSize' | numfmt --to=iec-i --suffix=B
134MiB
```

i am currently building the iso to see if the size has changed.
`nix-build ./nixos/release-combined.nix -A nixos.iso_gnome.x86_64-linux`

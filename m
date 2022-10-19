From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] profiles/minimal: reduce size
Date: Wed, 19 Oct 2022 22:56:15 +0000
Message-ID: <173661.c1284655706@nixpkgs.nixlore.dev>
In-Reply-To: <173661@nixpkgs.nixlore.dev>
References: <173661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173661#issuecomment-1284655706
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebased the pr on master(`git rebase --onto master HEAD~7`)

and built the iso (`nix build -f ./nixos/release-combined.nix  nixos.iso_minimal.x86_64-linux`) on master with and without this pr

but the size seems to be larger?

now
```
du -shc --apparent-size $(readlink -f result/iso/nixos-minimal-22.11pre56789.gfedcba-x86_64-linux.iso)
3.8G	/nix/store/w6aalmkc9w9mvmlmvcc4a6567h5ncrqg-nixos-minimal-22.11pre56789.gfedcba-x86_64-linux.iso/iso/nixos-minimal-22.11pre56789.gfedcba-x86_64-linux.iso
3.8G	total
```
before
```
$ du -shc --apparent-size $(readlink -f result/iso/nixos-minimal-22.11pre56789.gfedcba-x86_64-linux.iso)
2.2G	/nix/store/6lby9i5kx22qqgpin23klwpbf6nn6vxm-nixos-minimal-22.11pre56789.gfedcba-x86_64-linux.iso/iso/nixos-minimal-22.11pre56789.gfedcba-x86_64-linux.iso
2.2G	total
```

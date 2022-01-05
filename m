From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgs.path: Avoid copying when used via flake
Date: Wed, 05 Jan 2022 13:19:14 +0000
Message-ID: <153594.c1005678777@nixpkgs.nixlore.dev>
In-Reply-To: <153594@nixpkgs.nixlore.dev>
References: <153594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153594#issuecomment-1005678777
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we tried pretty much exactly this before giving up and copying subdirectories explicitly, since it doesn't seem to work:

```
locking path '/nix/store/0n8zdf8sn8hk1pdqczgczz09gf8rcx97-mf2c1hpfds2fv501d1jc6pxc07qym974-nixpkgs'
lock acquired on '/nix/store/0n8zdf8sn8hk1pdqczgczz09gf8rcx97-mf2c1hpfds2fv501d1jc6pxc07qym974-nixpkgs.lock'
'/nix/store/0n8zdf8sn8hk1pdqczgczz09gf8rcx97-mf2c1hpfds2fv501d1jc6pxc07qym974-nixpkgs/.editorconfig' has hash 'sha256:1wkj2wfy26ylp3dbrhbiw71y9fci11mbi8pj7zsdw8i1xncll2g3'
linking '/nix/store/0n8zdf8sn8hk1pdqczgczz09gf8rcx97-mf2c1hpfds2fv501d1jc6pxc07qym974-nixpkgs/.editorconfig' to '/nix/store/.links/1wkj2wfy26ylp3dbrhbiw71y9fci11mbi8pj7zsdw8i1xncll2g3'
'/nix/store/0n8zdf8sn8hk1pdqczgczz09gf8rcx97-mf2c1hpfds2fv501d1jc6pxc07qym974-nixpkgs/.git/HEAD' has hash 'sha256:0fq06xi94yqqr4snhcgax31da3rmyzd0wm6804xgks8psjgrr4wf'
[ repeat for all of nixpkgs ]
```

the only way to avoid having a redundant copy is to force the name of the resulting store path to be the same as the source store path (eg, `path { name = "source"; path = pkgs.path; }`), but that only avoids the duplication, not the copy. all the hashing and comparing will still take place, at which point it's much cheaper to only copy the necessary directories.

the resulting drv for lazy-options starts like this:
```
❯ nix show-derivation /nix/store/k5mzim7l3rdh02xpflgks82cb6scdbrn-lazy-options.json.drv
{
  "/nix/store/k5mzim7l3rdh02xpflgks82cb6scdbrn-lazy-options.json.drv": {
    "outputs": {
      "out": {
        "path": "/nix/store/lrzp2dipfv773wvf4mr5lk2rfrj2r07i-lazy-options.json"
      }
    },
    "inputSrcs": [
      "/nix/store/0n8zdf8sn8hk1pdqczgczz09gf8rcx97-mf2c1hpfds2fv501d1jc6pxc07qym974-nixpkgs",
      "/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh"
    ],
```

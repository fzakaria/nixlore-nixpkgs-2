From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve: > curl: (3) URL rejected: Malformed input to a URL function
Date: Mon, 10 Jul 2023 02:17:52 +0000
Message-ID: <242091.c1627973913@nixpkgs.nixlore.dev>
In-Reply-To: <242091@nixpkgs.nixlore.dev>
References: <242091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242091#issuecomment-1627973913
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bew I just ran your nix build command without error. What version of nix are you using?

```bash
/test nix --version
nix (Nix) 2.15.1
~/test NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:nixos/nixpkgs/nixos-unstable-small#davinci-resolve
~/test tree result
result
└── bin
    └── davinci-resolve -> /nix/store/w9pv3ihj4a9iq5arrnl02ik47k6m2dl6-davinci-resolve-bwrap

1 directory, 1 file
```

### EDIT:

Also can you put more info about the curl error you're seeing? Just want to make sure its the derivation and not nix being the one throwing the error.

I figured I would try `2.16` too but that seems fine also
```bash
/test nix shell nixpkgs#nixVersions.nix_2_16
~/test nix --version
nix (Nix) 2.16.1
~/test NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:nixos/nixpkgs/nixos-unstable-small#davinci-resolve
~/test tree result
result
└── bin
    └── davinci-resolve -> /nix/store/w9pv3ihj4a9iq5arrnl02ik47k6m2dl6-davinci-resolve-bwrap

1 directory, 1 file
```

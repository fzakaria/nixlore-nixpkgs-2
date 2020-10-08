From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] pythonPackages: use latest qt version instead of 5.14
Date: Thu, 08 Oct 2020 17:50:22 +0000
Message-ID: <99956.c705727104@nixpkgs.nixlore.dev>
In-Reply-To: <99956@nixpkgs.nixlore.dev>
References: <99956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99956#issuecomment-705727104
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was helpful:

```
>> $(nix-build -A nixUnstable)/bin/nix eval --impure --expr 'with import ./. {}; import ./dep-ver-consistent.nix lib false 1 "qtbase" kdeconnect'
trace: x.pkg.version == 5.14.2 != 5.15.0 == dep0.pkg.version
  where
    dep0.parent.outPath == /nix/store/acgqlww61g8nmcyqn96fvdir8fgd9h6a-qtmultimedia-5.15.0-dev
    dep0.pkg.outPath == /nix/store/njywy8s62w93ymr822sc9cl03nv72q7r-qtbase-5.15.0-dev
    x.parent.outPath == /nix/store/7bxbjcp3j3rgj4g81vq91kqk7vz00i8y-kdoctools-5.73.0-dev
    x.pkg.outPath == /nix/store/vm9m827nfcnlf97y53bn65zaadw8pasp-qtbase-5.14.2-dev
```

Though it's not easy to trace it...

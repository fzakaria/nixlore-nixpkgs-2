From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jextract: install with bundle binaries
Date: Sun, 06 Aug 2023 17:16:10 +0000
Message-ID: <247542.c1666925333@nixpkgs.nixlore.dev>
In-Reply-To: <247542@nixpkgs.nixlore.dev>
References: <247542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247542#issuecomment-1666925333
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to join NixOS/Nixpkgs contributors!

It's more advised to use the hooks provided by `jdk20` package, like

```Nix
{
  #...
  nativeBuildInputs = [
    jdk20
    gradle
    makeWrapper
  ];

  buildInputs = [
    llvmPackages.libclang
  ];
  #...
}
```

Does this work for you? It gave me the same results as yours with `./result/bin/jextract --help` and doesn't seem to produce errors.

EDIT: Doesn't work, ignore me, and it seems to be accepted as also in https://github.com/erictapen/nixpkgs/commit/6d6fee528373d5388109912c27916df019339fb3#diff-b1f1fb391878721c3eff509b332e6fb2752030c950f72e0ec15e10084f4813f9R24

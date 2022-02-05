From: "m4dc4p" <m4dc4p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unexpected dependencies when building docker image
Date: Sat, 05 Feb 2022 20:57:15 +0000
Message-ID: <155924.c1030697619@nixpkgs.nixlore.dev>
In-Reply-To: <155924@nixpkgs.nixlore.dev>
References: <155924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155924#issuecomment-1030697619
X-GitHub-Login: m4dc4p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think so. Nix finds a reference to the library in the executable produced. `xxx-core` is the executable in the below; `xxx-shared` is a shared library (containing the data files):

```
$ nix why-depends ...-xxxx-core-0.0.0  ...-ghc-8.10.7
/nix/store/hvx06a9cnijqf4pqq9s8lvbz8ncfbr15-xxxx-core-0.0.0
└───bin/xxxx-core: …xxxx_shared_datadir./nix/store/ai5ncjrwa91x6q9m44p2hykbs5rib86w-xxxx-shared-0.0.0/share/x86_…
    → /nix/store/ai5ncjrwa91x6q9m44p2hykbs5rib86w-xxxx-shared-0.0.0
    └───lib/ghc-8.10.7/package.conf.d/xxxx-shared-0.0.0-4PTUc3LgwErFQdModM8LE.conf: …p5-gmp-6.2.1/lib.    /nix/store/86hjrkd6c14lq05ysspmp5qn02pa7jvr-ghc-8.10.7/lib..dynamic-library…
        → /nix/store/86hjrkd6c14lq05ysspmp5qn02pa7jvr-ghc-8.10.7
```

Right now, I think the only way to avoid this is not use the `data-files` feature.

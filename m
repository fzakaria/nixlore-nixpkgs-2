From: "mikeplus64" <mikeplus64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell infrastructure doesn't include sublibs with cabal
Date: Mon, 02 Feb 2026 01:39:30 +0000
Message-ID: <191481.c3832483851@nixpkgs.nixlore.dev>
In-Reply-To: <191481@nixpkgs.nixlore.dev>
References: <191481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191481#issuecomment-3832483851
X-GitHub-Login: mikeplus64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My reproducer is actually wrong, I will open again if I find one with a public sublib.

I can't get this to work - https://gitlab.com/_mike/sublib-test/-/tree/nix-default?ref_type=heads - `ghc-pkg list` does show the sublibrary is there, but `cabal` can't seem to use it. See error below, but the setup is a fairly basic/standard I think `flake.nix` which adds an "external" library [`streaming-json`](gitlab.com/_mike/streaming-json) to `haskellPackages`, which has a public sublibrary `streaming-json-servant`, which that cabal file under `sublib-test` would like to use. (The same setup does seem to work for a cabal-install on its own, and stack, and haskell.nix, see the other branches on that repo.)

```
sublib-test 󱗆  "nix-default"⇡1 "(no description set)" (EMPTY) [0 +0-0]❯ nix develop
dev > cabal repl
Resolving dependencies...
Error: [Cabal-7107]
Could not resolve dependencies:
[__0] trying: example-0.1.0.0 (user goal)
[__1] unknown package: streaming-json (dependency of example)
[__1] fail (backjumping, conflict set: example, streaming-json)
After searching the rest of the dependency tree exhaustively, these were the goals I've had most trouble fulfilling: example, streaming-json
dev > ghc-pkg list
/nix/store/8nhxhqxqh6v7xi21n2nnmd1g7y0x397n-ghc-9.12.2-with-packages/lib/ghc-9.12.2/lib/package.conf.d
    Cabal-3.14.1.0
    Cabal-syntax-3.14.1.0
    OneTuple-0.4.2
    QuickCheck-2.15.0.1
    StateVar-1.2.2
    aeson-2.2.3.0
    ansi-terminal-1.1.5
    ansi-terminal-types-1.1.3
    array-0.5.8.0
    assoc-1.1.1
    async-2.2.5
    attoparsec-0.14.4
    z-attoparsec-z-attoparsec-internal-0.14.4
    base-4.21.0.0
    base-orphans-0.9.3
    bifunctors-5.6.2
    binary-0.8.9.3
    boring-0.2.2
    bytestring-0.12.2.0
    case-insensitive-1.2.1.0
    character-ps-0.1
    colour-2.3.6
    comonad-5.0.9
    constraints-0.14.2
    containers-0.7
    contravariant-1.5.5
    cookie-0.5.1
    data-default-0.8.0.1
    data-default-class-0.2.0.0
    data-fix-0.3.4
    dec-0.0.6
    deepseq-1.5.1.0
    directory-1.3.9.0
    distributive-0.6.2.1
    dlist-1.0
    exceptions-0.10.9
    file-io-0.1.5
    filepath-1.5.4.0
    generically-0.1.1
    generics-sop-0.5.1.4
    ghc-9.12.2
    ghc-bignum-1.3
    ghc-boot-9.12.2
    ghc-boot-th-9.12.2
    ghc-compact-0.1.0.0
    ghc-experimental-9.1202.0
    ghc-heap-9.12.2
    ghc-internal-9.1202.0
    ghc-platform-0.1.0.0
    ghc-prim-0.13.0
    ghc-toolchain-0.1.0.0
    ghci-9.12.2
    haddock-api-2.30.0
    haddock-library-1.11.0
    hashable-1.5.0.0
    haskeline-0.8.2.1
    hpc-0.7.0.2
    http-api-data-0.6.2
    http-media-0.8.1.1
    http-types-0.12.4
    indexed-traversable-0.1.4
    indexed-traversable-instances-0.1.2
    integer-conversion-0.1.1
    integer-gmp-1.1
    integer-logarithms-1.0.4
    mmorph-1.2.1
    mtl-2.3.1
    network-uri-2.6.4.2
    optparse-applicative-0.18.1.0
    os-string-2.0.7
    parsec-3.1.18.0
    pretty-1.1.3.6
    prettyprinter-1.7.1
    prettyprinter-ansi-terminal-1.1.3
    primitive-0.9.1.0
    process-1.6.25.0
    random-1.2.1.3
    rts-1.0.2
    safe-exceptions-0.1.7.4
    scientific-0.3.8.0
    semaphore-compat-1.0.0
    semialign-1.3.1
    semigroupoids-6.0.1
    servant-0.20.3.0
    singleton-bool-0.1.8
    some-1.0.6
    sop-core-0.5.0.2
    splitmix-0.1.3.1
    stm-2.5.3.1
    streaming-0.2.4.0
    streaming-json-0.1.0.0
    z-streaming-json-z-streaming-json-servant-0.1.0.0
    strict-0.5.1
    system-cxx-std-lib-1.0
    tagged-0.8.9
    tasty-1.5.3
    template-haskell-2.23.0.0
    terminfo-0.4.1.7
    text-2.1.2
    text-iso8601-0.1.1
    text-short-0.1.6
    th-abstraction-0.7.1.0
    th-compat-0.1.6
    these-1.2.1
    time-1.14
    time-compat-1.9.8
    transformers-0.6.1.2
    transformers-base-0.4.6
    transformers-compat-0.7.2
    unix-2.8.6.0
    unliftio-0.2.25.1
    unliftio-core-0.2.1.0
    unordered-containers-0.2.20.1
    utf8-string-1.0.2
    uuid-types-1.0.6
    vault-0.3.1.6
    vector-0.13.2.0
    z-vector-z-benchmarks-O2-0.13.2.0
    vector-stream-0.1.0.1
    witherable-0.5
    xhtml-3000.2.2.1
```

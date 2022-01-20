From: "torgeirsh" <torgeirsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unexpected dependencies when building docker image
Date: Thu, 20 Jan 2022 19:05:10 +0000
Message-ID: <155924.c1017830807@nixpkgs.nixlore.dev>
In-Reply-To: <155924@nixpkgs.nixlore.dev>
References: <155924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155924#issuecomment-1017830807
X-GitHub-Login: torgeirsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! If you don't mind, I would like to get a better understanding of why static linking is necessary. Using the following cabal file, the result doesn't depend on ghc, even though I don't use justStaticExecutables:
```
cabal-version: 1.12

name: test
version: 0.1.0.0

executable test
    main-is: Main.hs
    build-depends: base
```
You mention that base is bundled with ghc, but here I'm able to link to base without incurring a dependency on ghc. I'm confused about why this situation changes when a library is added to the cabal file, and why static linking is the issue.

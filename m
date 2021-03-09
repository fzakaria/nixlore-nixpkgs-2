From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please add derivations for Amazon Corretto JDK (8, 11, 15)
Date: Tue, 09 Mar 2021 22:32:17 +0000
Message-ID: <114795.c794544938@nixpkgs.nixlore.dev>
In-Reply-To: <114795@nixpkgs.nixlore.dev>
References: <114795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114795#issuecomment-794544938
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd misread the prerequisites for AWS CDK (https://cdkworkshop.com/15-prerequisites/800-java.html), actually.

Yeah, best just use the `jdk8` package.

> Perhaps rather than building from source, it could be a derivation linking to the official packages?

It's not trivial to run prebuilt binaries in a Nix environment. They need to be patched to reference (link to) shared libraries in the Nix store. Even then, I'm not sure if we would still be allowed to call it Amazon Coretto JDK since we would have to modify the binaries.

> Nevertheless, other packager managers (e.g., Homebrew's correto cask) seem to provide this as a package, so I thought it would be useful for it to be available via nix.

Unless there's some feature missing in our own OpenJDK builds, I would strongly prefer not to package yet another binary JDK.

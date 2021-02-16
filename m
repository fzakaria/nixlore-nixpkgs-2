From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages: add @swc in separate directory
Date: Tue, 16 Feb 2021 23:19:17 +0000
Message-ID: <113294.c780180857@nixpkgs.nixlore.dev>
In-Reply-To: <113294@nixpkgs.nixlore.dev>
References: <113294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113294#issuecomment-780180857
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svanderburg Here is my idea of something like the nix store.

The `node-packages` directory contains many folders with the dependency names like.
(I haven't figured out yet the best naming scheme for @babel/core dependencies)
```
/at-babel-slash-core
/at-babel-slash-runtime
```
Within each directory there are a directory for each version
```
/at-babel-slash-core/7.1.3
/at-babel-slash-core/7.12.1
```
Each of those contains a nix expression with references to other js dependencies (stored in the same node-packages directory) and their nix expression.

The problem with this approach lies in
- generating automatically the nix expression for a nodePackage if not found in the store
- Figuring out when to remove a version when it's no longer needed
- Commiting all of the files would obviously result in quite some lines. Maybe that's not a problem?

This is essentially what nix does with nix packages. This approach could be generalizable to other package managers? Not sure.

I think this is what @FRidh is referring to.

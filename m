From: "hurricanehrndz" <hurricanehrndz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some tree-sitter grammars fail to build on darwin
Date: Mon, 31 May 2021 03:19:46 +0000
Message-ID: <124396.c851138898@nixpkgs.nixlore.dev>
In-Reply-To: <124396@nixpkgs.nixlore.dev>
References: <124396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124396#issuecomment-851138898
X-GitHub-Login: hurricanehrndz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can test, is this issue at all related to this: https://github.com/NixOS/nixpkgs/pull/54624/commits/77550df8e68b5034d6a434c709be69adee1940cc

The build succeeds with the following on mac, it just does not in the derivation.
```
nix-shell --pure -p stdenv
$CC -o parser.so -I./src src/parser.c src/scanner.cc -shared -Os -lstdc++ -fPIC
```

From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: debug symbols (`enableDebugging` and `separateDebugInfo`) broken on darwin
Date: Sun, 27 Sep 2026 09:48:29 +0000
Message-ID: <207816.c5854793652@nixpkgs.nixlore.dev>
In-Reply-To: <207816@nixpkgs.nixlore.dev>
References: <207816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207816#issuecomment-5854793652
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-build -E 'with import <nixpkgs> {}; (enableDebugging hello).overrideAttrs (old: { postInstall = "dsymutil $out/bin/hello"; })'
```
This produce `.dSYM` dir in `hello-<hash>/bin/.dSYM/` and now debug symbols works fine

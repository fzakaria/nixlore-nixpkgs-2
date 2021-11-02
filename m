From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: use CXX to compile C++, optimize and strip
Date: Tue, 02 Nov 2021 06:23:36 +0000
Message-ID: <143703.c957133943@nixpkgs.nixlore.dev>
In-Reply-To: <143703@nixpkgs.nixlore.dev>
References: <143703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143703#issuecomment-957133943
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thefloweringash

That's unfortunate. But if darwin doesn't have `gcc` in the parser closure anyway, we could just use conditional strip,
```nix
# Strip failed on darwin: strip: error: symbols referenced by indirect symbol table entries that can't be stripped
fixupPhase = lib.optionalString stdenv.isLinux ''
  runHook preFixup
  $STRIP $out/parser
  runHook postFixup
'';
```

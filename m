From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce withCFlags
Date: Wed, 25 Aug 2021 12:58:15 +0000
Message-ID: <135533.c905478523@nixpkgs.nixlore.dev>
In-Reply-To: <135533@nixpkgs.nixlore.dev>
References: <135533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135533#issuecomment-905478523
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sternenseemann I made an attrset on the advice of @cleverca22 who suggested the errors are more appropriate when you don't supply one of the arguments. If I were to do it like you suggested, then it would not be clear in the error message _which_ argument was missing. This way, it will fail and report in the log that "compilerFlags" or "stdenv" is missing, by name.

But then it's much more cumbersome to use currying to make additional adapters out of the adapter:

```nix
let
  optimize2Adapter = withCFlags [ "-O2" ];
  sanitizeAdapter = withCFlags [ "-fsanitize=address" ];
in
```

versus

```nix
let
  optimize2Adapter = stdenv:  withCFlags { compilerFlags = [ "-O2" ]; inherit stdenv; };
  sanitizeAdapter = stdenv: withCFlags { compilerFlags = [ "-fsanitize=address" ]; inherit stdenv; };
in
```

Since all adapters are made like I suggested, the consistency should make this quite obvious, whereas you need to remember the `compilerFlags` argument in the second case even.

From: "evanrelf" <evanrelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: Add infrastructure for native-comp
Date: Mon, 03 Aug 2020 17:02:30 +0000
Message-ID: <93716.c668133406@nixpkgs.nixlore.dev>
In-Reply-To: <93716@nixpkgs.nixlore.dev>
References: <93716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93716#issuecomment-668133406
X-GitHub-Login: evanrelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@antifuchs Could it be because `stdenv.cc` on Darwin is set to `clang`?

```
nix-repl> pkgs.stdenv.cc.cc.name
"clang-7.1.0"
```

You probably need to force it to use `gcc` explicitly, rather than `stdenv.cc`.

**EDIT:** Actually I think I misunderstood the error... it's complaining about `libgccjit` failing, not the C compiler failing to work with it.

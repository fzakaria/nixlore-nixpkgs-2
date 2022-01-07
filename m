From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add new assert function: assertSubListOf
Date: Fri, 07 Jan 2022 09:29:17 +0000
Message-ID: <153740.c1007260798@nixpkgs.nixlore.dev>
In-Reply-To: <153740@nixpkgs.nixlore.dev>
References: <153740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153740#issuecomment-1007260798
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the idea is spot on, `assert` is meant for internal invariants, not input validation. We should probably deprecate the `asserts.nix` file and base things on throw instead.


```
nix-repl> assert lib.assertSubListOf "hi" ["hoi"] ["hey"]
          ;
          true
trace: hi must be a sublist of [
  "hey"
], but contains: [
  "hoi"
]
error: assertion '((((lib).assertSubListOf  "hi")  [ ("hoi") ])  [ ("hey") ])' failed

       at «string»:1:1:

            1| assert lib.assertSubListOf "hi" ["hoi"] ["hey"]
             | ^
            2| ;
```

This is way too much text. It shows the code of the failing assertion twice. That'd be acceptable for an implementation error, which shouldn't happen, but not for an input error from the configuration, or even the caller (which is not part of the implementation).


In fact, true assertions are quite rare in Nix expressions, because it is generally not used for writing programs with invariants and it increases strictness, which can cause infinite recursions.

Perhaps you could use `throw` instead? See also `throwIfNot` https://github.com/NixOS/nixpkgs/pull/151748

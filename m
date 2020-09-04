From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Improve `generators.toPretty`
Date: Fri, 04 Sep 2020 16:24:23 +0000
Message-ID: <97133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97133
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
For big Nix expressions, `toPretty` can be very hard to read, as it doesn't output any newlines. This PR implements the `multiline` option for `toPretty`, enabled by default, which makes it output newlines with proper indentation. Example output:
```nix
{
  foo = {
    bar = 10;
    baz = [
      "baz"
    ];
  };
}
```

In addition, I made some other improvements:
- Don't quote attribute names if they don't need to be quoted by using `escapeNixIdentifier`, introduced in https://github.com/NixOS/nixpkgs/pull/82461/commits/f9eb3d158a47dccb1e4762f3ed91f224fc96dc7e
- Switch away from the δ and λ symbols for derivations and functions respectively
- Multiline strings are printed correctly now

Ping @Profpatsch @rycee 

Best reviewed commit-by-commit. Specifically there's one commit in there that just refactors the function without changing its behavior.

###### Things done

- [x] Added a new test case for all functionality

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97133
base-commit: 2a14d21224f1eae5c4580a17ccac9d5158e31a9a

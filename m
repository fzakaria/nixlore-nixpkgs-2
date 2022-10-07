From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [nothing to see here] lib: Add functionInfo
Date: Fri, 07 Oct 2022 21:24:04 +0000
Message-ID: <194992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194992
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Adds a powerful `functionInfo` function, giving you more information about your functions!

```nix
functionInfo builtins.add ->
  {
    type = "builtin";
  }

functionInfo (arg: arg + 1) ->
  {
    type = "argument";
    argumentName = "arg";
  }

functionInfo (arg@{ a }: a + 1) ->
  {
    type = "attributes";
    argumentName = "arg";
    attributes = { a = false; };
    ellipsis = false;
  }
functionInfo ({ a ? 0, ...}: a + 1) ->
  {
    type = "attributes";
    argumentName = null;
    attributes = { a = true; };
    ellipsis = true;
  }
```

PS: Don't look at the implementation

PPS: This PR is only half-serious, motivation came from https://github.com/NixOS/nixpkgs/pull/194514#discussion_r990477041, where this PR would actually have a good use case (cc @roberth)

###### Things done

---
GitHub: https://github.com/NixOS/nixpkgs/pull/194992
base-commit: 5e1fb1c3ad2efb36a718b03dca2669b41909adc4

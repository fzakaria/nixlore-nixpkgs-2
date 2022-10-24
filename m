From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `imports` preprocessing function
Date: Mon, 24 Oct 2022 13:27:39 +0000
Message-ID: <196584.c1289035272@nixpkgs.nixlore.dev>
In-Reply-To: <196584@nixpkgs.nixlore.dev>
References: <196584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196584#issuecomment-1289035272
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not just `imports = map lib.getDefaultNixosModuleIfFlakeExceptThisFunctionNameShouldBeShorter [ foo bar baz ]`?

I understand your motivation, but in this case I believe ergonomics beat simplicity.
I would agree 100% if the module system was "just a library" where it is ok to require the caller to come up with such solutions.
However, the way the module system is used is different from most libraries. Whereas a library is often something you integrate once and don't touch again, the module system is a embedded DSL where shorthand syntax makes the modules easier to read.

That all said, this issue suggested a wrong solution. @infinisil was right to point out (at NixCon) that this solution is too powerful. It allows the preprocessing function to be abused, making modules harder to understand, because a module system application could add crazy logic to the imports preprocessing function.

For this reason, I've created an alternative solution in https://github.com/NixOS/nixpkgs/pull/197547, which does not allow arbitrary transformations, but rather makes the concept of module "class" (`nixos`, `home-manager`, etc) explicit and also uses that to improve error messages.

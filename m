From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [documentation, module system] Lists are pretty bad for overriding
Date: Thu, 21 Sep 2023 16:48:31 +0000
Message-ID: <256535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256535
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Lists are pretty bad for overriding

This is a general observation in the context of a single option. If all modules that define the option provide their own mechanisms to customize it, that would be fine. (And with `systemPackages` they usually do, but this was meant to be a general observation.)

> Do you have any examples how they are bad for overriding, and how a set would be any better?

As mentioned, with attrsets, the attribute is an unambiguous key that you can use to do a `lib.mkForce`.
Lists also have keys - integers instead of strings - but these aren't unambiguous in a module system context, because of definition merging. If you have two modules that each contribute definitions to the option, the overriding module would need global knowledge about all modules to figure out the right key to override. Furthermore, the `listOf t` type has a merge operator that isn't commutative, so it would also couple to the order of `imports` and the import resolution algorithm (which currently performs strange reversals...)

_Originally posted by @roberth in https://github.com/NixOS/nixpkgs/issues/255086#issuecomment-1729947423_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256535

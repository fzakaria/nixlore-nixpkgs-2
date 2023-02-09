From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: A safe module system type for overlays
Date: Thu, 09 Feb 2023 10:25:48 +0000
Message-ID: <215486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215486
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Problem description**

Some overlays are sensitive to ordering.
The module system does not guarantee the ordering of definitions in mergeable types.

Currently, if you have two modules that each declare an overlay, the order in which you import these modules matters.

**Proposed solution**

Possible solutions:
 - an overlay type that requires all overlays to be explicitly sorted using `lib.mkAfter` etc
 - an overlay type that does accept multiple unordered overlays, but checks at overlay attribute granularity that the individual updates are well-ordered

See also
 - https://github.com/NixOS/nixpkgs/issues/147052

To apply such a new type in NixOS, we'll want to use a variant that perhaps only warns about a potential ambiguity, and we'll want to offer a way to turn that off.

Impossible solution: allow each overlay attribute to declare how it should be ordered amongst the overlays. This can't be done because we wouldn't know what `super` would be, and an overlay is currently allowed to let its attribute set structure (set of names) to depend on `super`, so we're asking for infinite recursions. Maybe there's a useful concept hiding here, but we shouldn't call that overlays.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215486

From: "quyse" <quyse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefetch-svn may return wrong hash due to keyword substitution
Date: Sat, 24 Oct 2020 21:20:22 +0000
Message-ID: <101600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101600
X-GitHub-Login: quyse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`nix-prefetch-svn` may calculate hash differently from `fetchsvn` if the target svn repository uses keyword substitution. In particular, `nix-prefetch-svn` apparently substitutes `$Date$` using local time zone, however (sandboxed) `nix-build` uses UTC, which results in different date strings, and hence hashes.

**To Reproduce**
Steps to reproduce the behavior:

`test.nix` (copied from `ctags` package):
```nix
let
  nixpkgs = import <nixpkgs> {};
in with nixpkgs;
fetchsvn {
  url = "https://svn.code.sf.net/p/ctags/code/trunk";
  rev = "816";
  sha256 = "0jmbkrmscbl64j71qffcc39x005jrmphx8kirs1g2ws44wil39hf";
}
```
`nix-build test.nix --no-link --check` agrees with the hash.

`nix-prefetch-svn https://svn.code.sf.net/p/ctags/code/trunk 816` reports different hash on my machine `0g9pgnrawf10c26y0xn832skf2ff30scdk3gj12ky0lhg1sa9bfm`.

**Expected behavior**
`nix-prefetch-svn` should return the same hash as `fetchsvn` expects.

**Additional context**
In this example the difference is due to `$Date$` substitution performed differently by `fetchsvn` and by `nix-prefetch-svn`. Excerpt from the diff between store dirs returned by `nix-build` and `nix-prefetch-svn`:
```diff
diff -r -U3 /nix/store/dvrx54bbzkjjrgb14gk6pq4g1j5xy6hw-code-r816/Eiffel/external_addressing.e /nix/store/ix0i60ah9r07vf60l94cgbfd20lg728w-code-r816/Eiffel/external_addressing.e
--- /nix/store/dvrx54bbzkjjrgb14gk6pq4g1j5xy6hw-code-r816/Eiffel/external_addressing.e  1970-01-01 03:00:01.000000000 +0300
+++ /nix/store/ix0i60ah9r07vf60l94cgbfd20lg728w-code-r816/Eiffel/external_addressing.e  1970-01-01 03:00:01.000000000 +0300
@@ -2,7 +2,7 @@
 
        description: "Compiler-dependent external addressing of objects"
        revision: "$Revision: 189 $"
-       date: "$Date: 2002-08-26 03:16:52 +0000 (Mon, 26 Aug 2002) $"
+       date: "$Date: 2002-08-26 07:16:52 +0400 (Mon, 26 Aug 2002) $"
        copyright: "Copyright 2002 Darren Hiebert and others"
        license: "Eiffel Forum License, version 1"
 
diff -r -U3 /nix/store/dvrx54bbzkjjrgb14gk6pq4g1j5xy6hw-code-r816/Eiffel/tag_entry.e /nix/store/ix0i60ah9r07vf60l94cgbfd20lg728w-code-r816/Eiffel/tag_entry.e
--- /nix/store/dvrx54bbzkjjrgb14gk6pq4g1j5xy6hw-code-r816/Eiffel/tag_entry.e    1970-01-01 03:00:01.000000000 +0300
+++ /nix/store/ix0i60ah9r07vf60l94cgbfd20lg728w-code-r816/Eiffel/tag_entry.e    1970-01-01 03:00:01.000000000 +0300
@@ -2,7 +2,7 @@
 
        description: "Describes a single entry in a tag file."
        revision: "$Revision: 195 $"
-       date: "$Date: 2002-08-28 04:49:14 +0000 (Wed, 28 Aug 2002) $"
+       date: "$Date: 2002-08-28 08:49:14 +0400 (Wed, 28 Aug 2002) $"
        copyright: "Copyright 2002 Darren Hiebert and others"
        license: "Eiffel Forum License, version 1"
 
diff -r -U3 /nix/store/dvrx54bbzkjjrgb14gk6pq4g1j5xy6hw-code-r816/Eiffel/tag_extension_fields.e /nix/store/ix0i60ah9r07vf60l94cgbfd20lg728w-code-r816/Eiffel/tag_extension_fields.e
--- /nix/store/dvrx54bbzkjjrgb14gk6pq4g1j5xy6hw-code-r816/Eiffel/tag_extension_fields.e 1970-01-01 03:00:01.000000000 +0300
+++ /nix/store/ix0i60ah9r07vf60l94cgbfd20lg728w-code-r816/Eiffel/tag_extension_fields.e 1970-01-01 03:00:01.000000000 +0300
@@ -2,7 +2,7 @@
 
        description: "Variable extension fields for tag file entry."
        revision: "$Revision: 189 $"
-       date: "$Date: 2002-08-26 03:16:52 +0000 (Mon, 26 Aug 2002) $"
+       date: "$Date: 2002-08-26 07:16:52 +0400 (Mon, 26 Aug 2002) $"
        copyright: "Copyright 2002 Darren Hiebert and others"
        license: "Eiffel Forum License, version 1"

... 
```
So at the very least, it seems that `nix-prefetch-svn` should use UTC for expanding `$Date$`.

Note I am not very familiar with Subversion and didn't even know about keyword substitution until today. I guess the problem may be bigger than just `$Date$`.

This was discovered while debugging my (invalid) PR https://github.com/NixOS/nixpkgs/pull/101590.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.14-arch1-1, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(quyse): `""`
 - channels(root): `"nixpkgs-21.03pre246624.cfed29bfcb2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101600

From: "quyse" <quyse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctags: fix sha256
Date: Sat, 24 Oct 2020 20:49:18 +0000
Message-ID: <101590.c716053261@nixpkgs.nixlore.dev>
In-Reply-To: <101590@nixpkgs.nixlore.dev>
References: <101590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101590#issuecomment-716053261
X-GitHub-Login: quyse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, building the derivation with `nix-build` and using `nix-prefetch-svn` actually return different hashes and store paths.
nix-build indeed calculates current (pre-PR) hash `0jmbkrmscbl64j71qffcc39x005jrmphx8kirs1g2ws44wil39hf` and `/nix/store/dvrx54bbzkjjrgb14gk6pq4g1j5xy6hw-code-r816`.
nix-prefetch-svn returns hash `0g9pgnrawf10c26y0xn832skf2ff30scdk3gj12ky0lhg1sa9bfm` and `/nix/store/ix0i60ah9r07vf60l94cgbfd20lg728w-code-r816`.

Diffing paths returns (excerpt):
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

So apparently the difference is due to Subversion's keyword substitution of `$Date$`: it uses UTC or local time zone, depending on the tool.

So my PR is invalid, sorry about that.

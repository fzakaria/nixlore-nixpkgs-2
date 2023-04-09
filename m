From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_43_=E2=86=92_44?=
Date: Sun, 09 Apr 2023 10:11:02 +0000
Message-ID: <218143.c1501093509@nixpkgs.nixlore.dev>
In-Reply-To: <218143@nixpkgs.nixlore.dev>
References: <218143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218143#issuecomment-1501093509
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This probably compiles: https://github.com/bobby285271/nixpkgs/commit/1e2ccb0dd54ba6664e0b73f1189a67ef8151f963, but I have no way to test it other than building [on github-actions](https://github.com/bobby285271/nixpkgs-test/actions/runs/4649926881/jobs/8228606584).

Edit 1: I filed https://gitlab.gnome.org/GNOME/gtk/-/issues/5738

Edit 2: After checking the attempt in https://github.com/conda-forge/gtk4-feedstock/pull/35, I decided for `use of undeclared identifier 'NSPasteboardTypeURL'`, this will be more simple:

```diff
-        [ret addObject:NSPasteboardTypeURL];
+        [ret addObject:PTYPE(URL)];
```

Though I expect both way should do the same job (`#define PTYPE(k) (get_pasteboard_type(TYPE_##k))`)

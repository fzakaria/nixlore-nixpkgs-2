From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] tree-wide: fix unused installCheckPhase's (or be explicit about disabling them)
Date: Wed, 06 Apr 2022 19:22:05 +0000
Message-ID: <166730.c1090671531@nixpkgs.nixlore.dev>
In-Reply-To: <166730@nixpkgs.nixlore.dev>
References: <166730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166730#issuecomment-1090671531
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(The reason I had borg test verilog is that on master if you enable verilog tests a few /fail/, it looks like, but they pass here so seems like something broke that we should've caught with these tests if they were enabled as expected, or flaky test?)

Verilog test failure is in pr3366217g, and seems to "just" be the outputs out-of-order:

```diff
$ diff -u log/pr3366217g.log gold/pr3366217g.gold
--- log/pr3366217g.log	2022-04-06 15:12:03.987932374 -0500
+++ gold/pr3366217g.gold	2022-04-06 15:11:15.488136241 -0500
@@ -1,3 +1,3 @@
-./ivltests/pr3366217g.v:4: error: Enumeration name third and first have the same value: 32'sd2
 ./ivltests/pr3366217g.v:3: error: Enumeration name blue and green have the same value: 32'sd2
+./ivltests/pr3366217g.v:4: error: Enumeration name third and first have the same value: 32'sd2
 3 error(s) during elaboration.
```

Which seems to have been addressed in upstream's ivtest some time ago: https://github.com/steveicarus/iverilog/discussions/427#discussioncomment-215047 .  Regardless it doesn't seem like the produced verilog is buggy, despite the failure, which is good! :).

`ivtest` is included in `iverilog` these days, perhaps we move to unstable? Anyway that seems also something to handle in a dedicated PR/issue, just wanted to follow-up.

Disabling verilog tests accordingly until a fix is cooked up.

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vhd2vl: Fix executable name
Date: Fri, 15 Jul 2022 22:16:36 +0000
Message-ID: <177493.c1185990270@nixpkgs.nixlore.dev>
In-Reply-To: <177493@nixpkgs.nixlore.dev>
References: <177493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177493#issuecomment-1185990270
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it sounds like the tests (and even the executable?) are plain flaky/non-deterministic

Yes, the tests are nondeterministic.

> If that's the case it would make more sense to disable the tests.

Please do that instead.

> lets see if that also works on hydra.

They [were not working before #172443](https://hydra.nixos.org/log/a9xvzvm008nsc2jbp1pv8yy7kvvm1383-vhd2vl-unstable-2018-09-01.drv), with [this failure](https://hydra.nixos.org/log/a9xvzvm008nsc2jbp1pv8yy7kvvm1383-vhd2vl-unstable-2018-09-01.drv) (and perhaps others):
```
##### Diff #####################################################
diff -u --exclude=Makefile --exclude-from=examples/exclude translated_examples temp/verilog
diff -u '--exclude=Makefile' '--exclude-from=examples/exclude' translated_examples/fifo.v temp/verilog/fifo.v
--- translated_examples/fifo.v  2022-04-24 06:46:22.753796190 +0000
+++ temp/verilog/fifo.v 2022-04-24 06:46:25.960885942 +0000
@@ -74,7 +74,7 @@
   //--- Write address counter -------------
   //---------------------------------------
   assign add_WR_CE = (ifull == 1'b1) ? 1'b0 : (WR == 1'b0) ? 1'b0 : 1'b1;
-  assign n_add_WR = add_WR + 4'h1;
+  assign n_add_WR = (add_WR) + 4'h1;
   always @(posedge clk_WR, posedge rst) begin
     if((rst == 1'b1)) begin
       add_WR <= {5{1'b0}};
make: *** [Makefile:33: diff] Error 1
```

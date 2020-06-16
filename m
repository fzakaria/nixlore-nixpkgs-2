From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: consul VM tests are failing with lost consensus
Date: Tue, 16 Jun 2020 15:03:04 +0000
Message-ID: <90613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90613
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [Consul VM test](https://github.com/NixOS/nixpkgs/blob/823d171956312ba2bdba0359f0448cd6d838cb75/nixos/tests/consul.nix#L101-L141) I wrote is failing  on `unstable` ([example](https://github.com/NixOS/nixpkgs/pull/90331/checks?check_run_id=769985233)):

```
client2 # [ 3552.015709] consul[767]:     [...] error="rpc error making call: No cluster leader"
building of '/nix/store/...-vm-test-run-consul.drv' timed out after 3600 seconds
```

The problem is that when machines reboot in quick succession, consensus (and cluster leadership) is lost permanently, and 2-of-3 servers cannot continue to serve requests.

I have debugged it and found that it is already broken since #84402 (`consul: 1.6.2 -> 1.7.2`), but it was noticed only now.

:red_circle: **This is why we should run the relevant tests for every PR and should show big red warning signs when they fail!**

In any case, I have bisected the problem to be commit https://github.com/hashicorp/consul/commit/c47dbffe1c5464d8aa9794e58687d894f1e50df9, introduced between Consul `1.7.0-beta1` and `1.7.0-beta2`.

I have filed an upstream bug: https://github.com/hashicorp/consul/issues/8118

I also found a way to make the test pass:

```diff
--- a/nixos/tests/consul.nix
+++ b/nixos/tests/consul.nix
@@ -129,7 +130,10 @@ in {
 
         # Wait for recovery.
         for m in machines:
-            m.wait_until_succeeds("[ $(consul members | grep -o alive | wc -l) == 5 ]")
+            m.wait_until_succeeds(
+                "[ $(consul operator raft list-peers | grep true | wc -l) == 3 ]"
+            )
```

But I don't think that's good, because I think this is a fundamental issue with Consul that affects operations (the 2-of-3 HA promise being broken), so I think it should be fundamentally fixed, and that the test is right.

NixOS 20.03 still has Consul `1.6` so it does not suffer from this bug, but the next NixOS release will.

---

CC @Mic92 @numkem @endocrimes @danbst @vdemeester @pradeepchhetri as previous consule package contributors.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90613

From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lxd: explicitly load kernel modules
Date: Sun, 06 Dec 2020 11:38:52 +0000
Message-ID: <97692.c739490388@nixpkgs.nixlore.dev>
In-Reply-To: <97692@nixpkgs.nixlore.dev>
References: <97692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97692#issuecomment-739490388
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 seems like there's a race condition between `lxc config set ...` and our assertions, which makes the tests non-deterministic - adding `lxc restart test` in-between fixes this inconvenience:

```patch
diff --git a/nixos/tests/lxd.nix b/nixos/tests/lxd.nix
index d1e64238..fc549aed 100644
--- a/nixos/tests/lxd.nix
+++ b/nixos/tests/lxd.nix
@@ -96,6 +96,7 @@ in {
         ## limits.cpu ##

         machine.succeed("lxc config set test limits.cpu 1")
+        machine.succeed("lxc restart test")

         # Since Alpine doesn't have `nproc` pre-installed, we've gotta resort
         # to the primal methods
@@ -115,6 +116,7 @@ in {
         ## limits.memory ##

         machine.succeed("lxc config set test limits.memory 64MB")
+        machine.succeed("lxc restart test")

         assert (
             "MemTotal:          62500 kB"
```

From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/79] nixos/tests/containers-next/config-activation: remove unneeded f-str exprs
Date: Tue, 05 Oct 2021 19:47:28 +0000
Message-ID: <140669.patch.6ba0180f9404@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/6ba0180f94048857351530a5e86cad2c4e51a93e
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/containers-next/config-activation.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/containers-next/config-activation.nix b/nixos/tests/containers-next/config-activation.nix
index c9a3ca1500c1..d640aba6aa92 100644
--- a/nixos/tests/containers-next/config-activation.nix
+++ b/nixos/tests/containers-next/config-activation.nix
@@ -159,12 +159,12 @@ in {
 
         base.wait_until_succeeds("ping -c3 10.231.138.2 >&2")
         base.succeed(
-            f"systemd-run -M restart --pty --quiet -- /bin/sh --login -c 'test -e /foo/systemd'"
+            "systemd-run -M restart --pty --quiet -- /bin/sh --login -c 'test -e /foo/systemd'"
         )
 
         # A reload is forced for this machine, but a reload doesn't refresh bind mounts.
         base.fail(
-            f"systemd-run -M reload --pty --quiet -- /bin/sh --login -c 'test -e /foo/systemd'"
+            "systemd-run -M reload --pty --quiet -- /bin/sh --login -c 'test -e /foo/systemd'"
         )
 
     with subtest("More changes"):
@@ -172,10 +172,10 @@ in {
             "${change2}/bin/switch-to-configuration test 2>&1 | tee /dev/stderr"
         )
 
-        base.wait_until_succeeds(f"ping -c3 10.231.136.2 >&2")
+        base.wait_until_succeeds("ping -c3 10.231.136.2 >&2")
 
         base.succeed(
-            f"systemd-run -M dynamic --pty --quiet -- /bin/sh --login -c 'test -e /foo/systemd'"
+            "systemd-run -M dynamic --pty --quiet -- /bin/sh --login -c 'test -e /foo/systemd'"
         )
 
         base.wait_until_succeeds("ping -c3 10.231.150.2 >&2")

From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 78/79] nixos/containers-next: test privateuserschown on container migration
Date: Tue, 05 Oct 2021 19:47:43 +0000
Message-ID: <140669.patch.d20ccb10efa9@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/d20ccb10efa94b01bad69dcb321c1d85d79dda60
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/containers-next/migration.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/tests/containers-next/migration.nix b/nixos/tests/containers-next/migration.nix
index 2b1ef652d9f2..6b420983da6f 100644
--- a/nixos/tests/containers-next/migration.nix
+++ b/nixos/tests/containers-next/migration.nix
@@ -188,6 +188,10 @@ in {
         machine.succeed(
             "systemd-run -M test2 --pty --quiet -- /bin/sh --login -c 'cat /root/tmpfile | grep foobar'"
         )
+        machine.succeed("test 0 = $(stat /var/lib/nixos-containers/test2/root/tmpfile -c %u)")
+        machine.succeed(
+            "systemd-run -M test2 --pty --quiet -- /bin/sh --login -c 'test 0 = $(stat /root/tmpfile -c %u)'"
+        )
 
     with subtest("Prepare migration"):
         machine.succeed("machinectl poweroff test1")
@@ -217,6 +221,10 @@ in {
         machine.succeed(
             "systemd-run -M test2 --pty --quiet -- /bin/sh --login -c 'cat /root/tmpfile | grep foobar'"
         )
+        machine.succeed("test 60000 -lt $(stat /var/lib/machines/test2/root/tmpfile -c %u)")
+        machine.succeed(
+            "systemd-run -M test2 --pty --quiet -- /bin/sh --login -c 'test 0 = $(stat /root/tmpfile -c %u)'"
+        )
 
         machine.succeed("nixos-container start test3")
         machine.succeed("ping 10.232.13.1 -c3 >&2")

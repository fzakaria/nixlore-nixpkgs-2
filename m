From: "Andrey Golovizin" <ag@sologoc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/podman: test podman run --init
Date: Tue, 02 Mar 2021 09:19:07 +0000
Message-ID: <114821.patch.fd3f1ec19a93@nixpkgs.nixlore.dev>
In-Reply-To: <114821@nixpkgs.nixlore.dev>
References: <114821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114821/commits/fd3f1ec19a934d55fa68725db2aaf51146c82dc4
X-GitHub-Login: erosennin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/podman.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/tests/podman.nix b/nixos/tests/podman.nix
index 4985ff60365c..6078a936edea 100644
--- a/nixos/tests/podman.nix
+++ b/nixos/tests/podman.nix
@@ -96,6 +96,15 @@ import ./make-test-python.nix (
           podman.succeed(su_cmd("podman ps | grep sleeping"))
           podman.succeed(su_cmd("podman stop sleeping"))
           podman.succeed(su_cmd("podman rm sleeping"))
+
+      with subtest("Run container with init"):
+          podman.succeed(
+              "tar cv -C ${pkgs.pkgsStatic.busybox} . | podman import - busybox"
+          )
+          pid = podman.succeed("podman run --rm busybox readlink /proc/self").strip()
+          assert pid == "1"
+          pid = podman.succeed("podman run --rm --init busybox readlink /proc/self").strip()
+          assert pid == "2"
     '';
   }
 )

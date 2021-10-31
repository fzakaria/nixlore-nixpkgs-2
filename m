From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.podman: Test volume via docker socket
Date: Sun, 31 Oct 2021 12:28:31 +0000
Message-ID: <143989.patch.bc356cf2698e@nixpkgs.nixlore.dev>
In-Reply-To: <143989@nixpkgs.nixlore.dev>
References: <143989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143989/commits/bc356cf2698ef43cf4f70afddf89fa8c5d412357
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hangs.
---
 nixos/tests/podman.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/podman.nix b/nixos/tests/podman.nix
index b723b2165d86..b97b35a1e87f 100644
--- a/nixos/tests/podman.nix
+++ b/nixos/tests/podman.nix
@@ -141,6 +141,10 @@ import ./make-test-python.nix (
           podman.succeed("podman run --rm --name vol-write -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin -v test-volume:/data scratchimg /bin/sh -c 'echo volume-works >/data/file'")
           podman.succeed("podman run --rm --name vol-read -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin -v test-volume:/data scratchimg /bin/cat /data/file | grep volume-works")
 
+      with subtest("Podman volumes are writable and persistent, when created via docker socket"):
+          podman.succeed("docker run --rm --name vol-write -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin -v test-volume-2:/data scratchimg /bin/sh -c 'echo volume-works >/data/file'")
+          podman.succeed("docker run --rm --name vol-read -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin -v test-volume-2:/data scratchimg /bin/cat /data/file | grep volume-works")
+
       # TODO: add docker-compose test
 
     '';

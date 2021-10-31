From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.podman: Test that a volume is writable
Date: Sun, 31 Oct 2021 12:28:30 +0000
Message-ID: <143989.patch.3e06eeaf6d29@nixpkgs.nixlore.dev>
In-Reply-To: <143989@nixpkgs.nixlore.dev>
References: <143989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143989/commits/3e06eeaf6d29829dcbc51db0479443ab5640e458
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could find a configuration problem where a read-only location
is used for volumes.

I'm troubleshooting this problem in an arion project, but it
appears not to be as simple as this test case.
---
 nixos/tests/podman.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/podman.nix b/nixos/tests/podman.nix
index 6184561e6ddd..b723b2165d86 100644
--- a/nixos/tests/podman.nix
+++ b/nixos/tests/podman.nix
@@ -137,6 +137,10 @@ import ./make-test-python.nix (
       with subtest("A podman non-member can not use the docker cli"):
           podman.fail(su_cmd("docker version", user="mallory"))
 
+      with subtest("Podman volumes are writable and persistent"):
+          podman.succeed("podman run --rm --name vol-write -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin -v test-volume:/data scratchimg /bin/sh -c 'echo volume-works >/data/file'")
+          podman.succeed("podman run --rm --name vol-read -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin -v test-volume:/data scratchimg /bin/cat /data/file | grep volume-works")
+
       # TODO: add docker-compose test
 
     '';

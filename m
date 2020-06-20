From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/podman: use cgroupfs for rootless crun test
Date: Sat, 20 Jun 2020 00:32:56 +0000
Message-ID: <91138.patch.033ba9c73d4f@nixpkgs.nixlore.dev>
In-Reply-To: <91138@nixpkgs.nixlore.dev>
References: <91138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91138/commits/033ba9c73d4fe544db93fbf299cf7a4a0a786ea8
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/podman.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/podman.nix b/nixos/tests/podman.nix
index 9134a68ff386..7a83689a49a4 100644
--- a/nixos/tests/podman.nix
+++ b/nixos/tests/podman.nix
@@ -71,7 +71,7 @@ import ./make-test-python.nix (
           podman.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
           podman.succeed(
               su_cmd(
-                  "podman run --runtime=crun -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
+                  "podman run --cgroup-manager=cgroupfs --runtime=crun -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
               )
           )
           podman.succeed(su_cmd("podman ps | grep sleeping"))

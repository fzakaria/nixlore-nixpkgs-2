From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/podman: add zfs to rootful test
Date: Sun, 26 Feb 2023 01:23:57 +0000
Message-ID: <218355.patch.d6e0362bd03c@nixpkgs.nixlore.dev>
In-Reply-To: <218355@nixpkgs.nixlore.dev>
References: <218355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218355/commits/d6e0362bd03c222ab81eab94ab95c41388f55054
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/podman/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/podman/default.nix b/nixos/tests/podman/default.nix
index 69397197775f..0e1f420f2a7d 100644
--- a/nixos/tests/podman/default.nix
+++ b/nixos/tests/podman/default.nix
@@ -8,6 +8,10 @@ import ../make-test-python.nix (
     nodes = {
       rootful = { pkgs, ... }: {
         virtualisation.podman.enable = true;
+
+        # hack to ensure that podman built with and without zfs in extraPackages is cached
+        boot.supportedFilesystems = [ "zfs" ];
+        networking.hostId = "00000000";
       };
       rootless = { pkgs, ... }: {
         virtualisation.podman.enable = true;

From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: systemd: systemd.user.tmpfiles.users add default
Date: Tue, 17 Jan 2023 15:54:41 +0000
Message-ID: <211252.patch.f0f2c6bec922@nixpkgs.nixlore.dev>
In-Reply-To: <211252@nixpkgs.nixlore.dev>
References: <211252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211252/commits/f0f2c6bec922104a80764226a38e38c432597030
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/user.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/systemd/user.nix b/nixos/modules/system/boot/systemd/user.nix
index c91849bd2694..37bfea0b82fb 100644
--- a/nixos/modules/system/boot/systemd/user.nix
+++ b/nixos/modules/system/boot/systemd/user.nix
@@ -125,6 +125,7 @@ in {
           Per-user rules for creation, deletion and cleaning of volatile and
           temporary files automatically.
         '';
+        default = {};
         type = types.attrsOf (types.submodule {
           options = {
             rules = mkOption {

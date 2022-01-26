From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/thelounge: explicitly specify group in service config
Date: Wed, 26 Jan 2022 01:49:49 +0000
Message-ID: <156796.patch.f6fafd53feab@nixpkgs.nixlore.dev>
In-Reply-To: <156796@nixpkgs.nixlore.dev>
References: <156796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156796/commits/f6fafd53feab496939bfd199f34d7bbd70dd8bc1
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/thelounge.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
index 6c82456fd4bb..ec23c8d7e96e 100644
--- a/nixos/modules/services/networking/thelounge.nix
+++ b/nixos/modules/services/networking/thelounge.nix
@@ -170,6 +170,7 @@ in
       environment.THELOUNGE_PACKAGES = mkIf (cfg.plugins != [ ]) "${plugins}";
       serviceConfig = {
         User = "thelounge";
+        Group = "thelounge";
         StateDirectory = builtins.baseNameOf dataDir;
         ExecStart = "${pkgs.thelounge}/bin/thelounge start";
       };

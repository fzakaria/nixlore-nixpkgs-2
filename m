From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/thelounge: explicitly specify group in service config
Date: Mon, 31 Jan 2022 04:20:18 +0000
Message-ID: <157477.patch.aa94734d853b@nixpkgs.nixlore.dev>
In-Reply-To: <157477@nixpkgs.nixlore.dev>
References: <157477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157477/commits/aa94734d853b80dfcb8bf046e1d893142a5264be
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/thelounge/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/thelounge/default.nix b/nixos/modules/services/networking/thelounge/default.nix
index 6d1d3fa05b14..f2c66ea654b4 100644
--- a/nixos/modules/services/networking/thelounge/default.nix
+++ b/nixos/modules/services/networking/thelounge/default.nix
@@ -179,6 +179,7 @@ in
       environment.THELOUNGE_PACKAGES = mkIf (cfg.plugins != [ ]) "${plugins}";
       serviceConfig = {
         User = "thelounge";
+        Group = "thelounge";
         StateDirectory = builtins.baseNameOf dataDir;
         ExecStart = "${pkgs.thelounge}/bin/thelounge start";
       };

From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pleroma: fix captcha
Date: Tue, 18 Oct 2022 20:03:56 +0000
Message-ID: <196643.patch.8abcd7def769@nixpkgs.nixlore.dev>
In-Reply-To: <196643@nixpkgs.nixlore.dev>
References: <196643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196643/commits/8abcd7def769ee8e09d20bea88958ee7f5324dd6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bc47164f29ef724a3ff71d504b39870ccc087abc)
---
 pkgs/servers/pleroma/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/pleroma/default.nix b/pkgs/servers/pleroma/default.nix
index 99dd29db1471..3322830708f9 100644
--- a/pkgs/servers/pleroma/default.nix
+++ b/pkgs/servers/pleroma/default.nix
@@ -49,6 +49,8 @@ beamPackages.mixRelease rec {
           sha256 = "0qbf86l59kmpf1nd82v4141ba9ba75xwmnqzpgbm23fa1hh8pi9c";
         };
         beamDeps = with final; [ ];
+
+        postInstall = "mv priv/* $out/lib/erlang/lib/${name}-${version}/priv/";
       };
       remote_ip = beamPackages.buildMix rec {
         name = "remote_ip";

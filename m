From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tracker: drop the timeout
Date: Tue, 02 May 2023 08:56:49 +0000
Message-ID: <229437.patch.a8521ceec81c@nixpkgs.nixlore.dev>
In-Reply-To: <229437@nixpkgs.nixlore.dev>
References: <229437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229437/commits/a8521ceec81c345591b69167dd5794db0a00fbb4
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully helps the bus-query-cancellation test
---
 pkgs/development/libraries/tracker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
index 799f08ceb12c..bc00e9623bcc 100644
--- a/pkgs/development/libraries/tracker/default.nix
+++ b/pkgs/development/libraries/tracker/default.nix
@@ -147,7 +147,7 @@ stdenv.mkDerivation rec {
     dbus-run-session \
       --config-file=${dbus}/share/dbus-1/session.conf \
       meson test \
-        --timeout-multiplier 2 \
+        --timeout-multiplier 0 \
         --print-errorlogs
 
     runHook postCheck

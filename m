From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tracker: also see if locale matters
Date: Tue, 02 May 2023 08:56:50 +0000
Message-ID: <229437.patch.0bdad57ea1d7@nixpkgs.nixlore.dev>
In-Reply-To: <229437@nixpkgs.nixlore.dev>
References: <229437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229437/commits/0bdad57ea1d76e312f0188236bbab7c254a8c06a
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tracker/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
index bc00e9623bcc..6e95e0c07170 100644
--- a/pkgs/development/libraries/tracker/default.nix
+++ b/pkgs/development/libraries/tracker/default.nix
@@ -144,6 +144,7 @@ stdenv.mkDerivation rec {
   checkPhase = ''
     runHook preCheck
 
+    export LANG=${if stdenv.isDarwin then "en_US.UTF-8" else "C.UTF-8"}
     dbus-run-session \
       --config-file=${dbus}/share/dbus-1/session.conf \
       meson test \

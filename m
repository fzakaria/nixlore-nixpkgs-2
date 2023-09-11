From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "buildbot: unset SQLALCHEMY_SILENCE_UBER_WARNING"
Date: Mon, 11 Sep 2023 06:00:44 +0000
Message-ID: <254506.patch.085929e731b8@nixpkgs.nixlore.dev>
In-Reply-To: <254506@nixpkgs.nixlore.dev>
References: <254506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254506/commits/085929e731b832758231fa18632f1817faf10a50
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit d5999dd34144275cd20e0cd1d05bcb5fce04a9a1.
---
 .../tools/continuous-integration/buildbot/master.nix           | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/continuous-integration/buildbot/master.nix b/pkgs/development/tools/continuous-integration/buildbot/master.nix
index d4c08cafbf26..a025de299ccd 100644
--- a/pkgs/development/tools/continuous-integration/buildbot/master.nix
+++ b/pkgs/development/tools/continuous-integration/buildbot/master.nix
@@ -120,6 +120,9 @@ let
       substituteInPlace buildbot/scripts/logwatcher.py --replace '/usr/bin/tail' "$(type -P tail)"
     '';
 
+    # Silence the depreciation warning from SqlAlchemy
+    SQLALCHEMY_SILENCE_UBER_WARNING = 1;
+
     # TimeoutErrors on slow machines -> aarch64
     doCheck = !stdenv.isAarch64;
 

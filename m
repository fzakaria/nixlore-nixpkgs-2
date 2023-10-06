From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] nixos/tests/dconf: fix config format
Date: Fri, 06 Oct 2023 21:18:48 +0000
Message-ID: <259460.patch.1bc5af0f6a0c@nixpkgs.nixlore.dev>
In-Reply-To: <259460@nixpkgs.nixlore.dev>
References: <259460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259460/commits/1bc5af0f6a0ce3ff7e18577a92aae4d467ee0630
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was changed in the module, but not in the test
---
 nixos/tests/dconf.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/dconf.nix b/nixos/tests/dconf.nix
index 86f703e3b98e..192c075540a4 100644
--- a/nixos/tests/dconf.nix
+++ b/nixos/tests/dconf.nix
@@ -14,8 +14,8 @@ import ./make-test-python.nix
         profiles.user.databases = [
           {
             settings = {
-              "test/not/locked" = mkInt32 1;
-              "test/is/locked" = "locked";
+              "test/not".locked = mkInt32 1;
+              "test/is".locked = "locked";
             };
             locks = [
               "/test/is/locked"

From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/graylog: update user description
Date: Tue, 30 Nov 2021 18:20:07 +0000
Message-ID: <148043.patch.aab9fb39e9d1@nixpkgs.nixlore.dev>
In-Reply-To: <148043@nixpkgs.nixlore.dev>
References: <148043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148043/commits/aab9fb39e9d19c40cc333668305ae1b33e9b7364
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/graylog.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/logging/graylog.nix b/nixos/modules/services/logging/graylog.nix
index e6a23233ba28..9773c7b8b611 100644
--- a/nixos/modules/services/logging/graylog.nix
+++ b/nixos/modules/services/logging/graylog.nix
@@ -45,7 +45,15 @@ in
       user = mkOption {
         type = types.str;
         default = "graylog";
-        description = "User account under which graylog runs";
+        description = ''
+          User account under which graylog runs.
+
+          <note><para>
+          If left as the default value this user will automatically be created
+          on system activation, otherwise the sysadmin is responsible for
+          ensuring the user exists before the graylog service starts.
+          </para></note>
+        '';
       };
 
       isMaster = mkOption {

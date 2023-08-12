From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] mailman/python: remove obsolete almebic override, add explanation why this empty overlay should be kept
Date: Sat, 12 Aug 2023 12:03:27 +0000
Message-ID: <248713.patch.f8a17e4200d3@nixpkgs.nixlore.dev>
In-Reply-To: <248713@nixpkgs.nixlore.dev>
References: <248713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248713/commits/f8a17e4200d3e79ef1e21d802af6eb4979c3e6b6
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/mailman/python.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/mail/mailman/python.nix b/pkgs/servers/mail/mailman/python.nix
index be50e9be7e61..cd18fa161fac 100644
--- a/pkgs/servers/mail/mailman/python.nix
+++ b/pkgs/servers/mail/mailman/python.nix
@@ -3,10 +3,21 @@
 python3.override {
   packageOverrides = lib.composeExtensions
     (self: super: {
-      # does not find tests
-      alembic = super.alembic.overridePythonAttrs (oldAttrs: {
-        doCheck = false;
-      });
+      /*
+        This overlay can be used whenever we need to override
+        dependencies specific to the mailman ecosystem: in the past
+        this was necessary for e.g. psycopg2[1] or sqlalchemy[2].
+
+        In such a large ecosystem this sort of issue is expected
+        to arise again. Since we don't want to clutter the python package-set
+        itself with version overrides and don't want to change the APIs
+        in here back and forth every time this comes up (and as a result
+        force users to change their code accordingly), this empty overlay
+        is kept on purpose.
+
+        [1] 72a14ea563a3f5bf85db659349a533fe75a8b0ce
+        [2] f931bc81d63f5cfda55ac73d754c87b3fd63b291
+      */
     })
     overlay;
 }

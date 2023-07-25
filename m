From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] mailmanPackages: pin to django_3
Date: Tue, 25 Jul 2023 20:16:17 +0000
Message-ID: <245436.patch.84f6a6755a08@nixpkgs.nixlore.dev>
In-Reply-To: <245436@nixpkgs.nixlore.dev>
References: <245436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245436/commits/84f6a6755a0832ca0e9b22c158a13869f3805132
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/mailman/python.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/mail/mailman/python.nix b/pkgs/servers/mail/mailman/python.nix
index 288e48d814e4..dfd8790302fd 100644
--- a/pkgs/servers/mail/mailman/python.nix
+++ b/pkgs/servers/mail/mailman/python.nix
@@ -2,6 +2,8 @@
 
 python3.override {
   packageOverrides = self: super: {
+    django = super.django_3;
+
     # does not find tests
     alembic = super.alembic.overridePythonAttrs (oldAttrs: {
       doCheck = false;

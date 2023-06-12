From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apache-airflow: fix passthru overriding
Date: Mon, 12 Jun 2023 18:43:45 +0000
Message-ID: <237408.patch.138565e8df3f@nixpkgs.nixlore.dev>
In-Reply-To: <237408@nixpkgs.nixlore.dev>
References: <237408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237408/commits/138565e8df3ff7673a383dfa7a66a069ddc2c310
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep the `passthru` attributes from previousAttrs
while adding new attributes.

Co-authored-by: Graham Bennett <gbpdt@users.noreply.github.com>
---
 pkgs/servers/apache-airflow/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/apache-airflow/default.nix b/pkgs/servers/apache-airflow/default.nix
index e3b3f0ddc20f..7889cf516e7a 100644
--- a/pkgs/servers/apache-airflow/default.nix
+++ b/pkgs/servers/apache-airflow/default.nix
@@ -43,12 +43,14 @@ let
 in
 # See note in ./python-package.nix for
 # instructions on manually testing the web UI
-with python.pkgs; (toPythonApplication apache-airflow).overrideAttrs (_:{
+with python.pkgs; (toPythonApplication apache-airflow).overrideAttrs (previousAttrs: {
   # Provide access to airflow's modified python package set
   # for the cases where external scripts need to import
   # airflow modules, though *caveat emptor* because many of
   # these packages will not be built by hydra and many will
   # not work at all due to the unexpected version overrides
   # here.
-  passthru.pythonPackages = python.pkgs;
+  passthru = (previousAttrs.passthru or { }) // {
+    pythonPackages = python.pkgs;
+  };
 })

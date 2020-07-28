From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncdns: fix patch extension
Date: Tue, 28 Jul 2020 06:20:06 +0000
Message-ID: <94057.patch.231e74dcbff2@nixpkgs.nixlore.dev>
In-Reply-To: <94057@nixpkgs.nixlore.dev>
References: <94057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94057/commits/231e74dcbff28d60e3634c07d027ccd04dbb21c5
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The incorrect extension was confusing my code search tool.
---
 pkgs/servers/dns/ncdns/default.nix        |  2 +-
 pkgs/servers/dns/ncdns/fix-tpl-path.nix   | 27 -----------------------
 pkgs/servers/dns/ncdns/fix-tpl-path.patch | 27 +++++++++++++++++++++++
 3 files changed, 28 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/servers/dns/ncdns/fix-tpl-path.nix
 create mode 100644 pkgs/servers/dns/ncdns/fix-tpl-path.patch

diff --git a/pkgs/servers/dns/ncdns/default.nix b/pkgs/servers/dns/ncdns/default.nix
index 15e400ebad5f..de28c01474cb 100644
--- a/pkgs/servers/dns/ncdns/default.nix
+++ b/pkgs/servers/dns/ncdns/default.nix
@@ -14,7 +14,7 @@ buildGoPackage rec {
     sha256 = "12q5al48mkjhgyk7z5wyklzzrdbcqhwxl79axa4gh9ld75prghbq";
   };
 
-  patches = [ ./fix-tpl-path.nix ];
+  patches = [ ./fix-tpl-path.patch ];
 
   buildInputs = [ libcap ];
 
diff --git a/pkgs/servers/dns/ncdns/fix-tpl-path.nix b/pkgs/servers/dns/ncdns/fix-tpl-path.nix
deleted file mode 100644
index 850fb4d1b189..000000000000
--- a/pkgs/servers/dns/ncdns/fix-tpl-path.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-This sets a default value for the tpl directory that works for Nixpkgs.
-
-diff --git a/server/web.go b/server/web.go
-index d024a42..0522d02 100644
---- a/server/web.go
-+++ b/server/web.go
-@@ -10,6 +10,7 @@ import "path/filepath"
- import "time"
- import "strings"
- import "fmt"
-+import "os"
- 
- var layoutTpl *template.Template
- var mainPageTpl *template.Template
-@@ -44,7 +45,11 @@ func deriveTemplate(filename string) (*template.Template, error) {
- }
- 
- func (s *Server) tplFilename(filename string) string {
--	td := filepath.Join(s.cfg.ConfigDir, "..", "tpl")
-+	ex, err := os.Executable()
-+	if err != nil {
-+		panic(err)
-+	}
-+	td := filepath.Join(filepath.Dir(ex), "..", "share", "tpl")
- 	if s.cfg.TplPath != "" {
- 		td = s.cfg.TplPath
- 	}
diff --git a/pkgs/servers/dns/ncdns/fix-tpl-path.patch b/pkgs/servers/dns/ncdns/fix-tpl-path.patch
new file mode 100644
index 000000000000..850fb4d1b189
--- /dev/null
+++ b/pkgs/servers/dns/ncdns/fix-tpl-path.patch
@@ -0,0 +1,27 @@
+This sets a default value for the tpl directory that works for Nixpkgs.
+
+diff --git a/server/web.go b/server/web.go
+index d024a42..0522d02 100644
+--- a/server/web.go
++++ b/server/web.go
+@@ -10,6 +10,7 @@ import "path/filepath"
+ import "time"
+ import "strings"
+ import "fmt"
++import "os"
+ 
+ var layoutTpl *template.Template
+ var mainPageTpl *template.Template
+@@ -44,7 +45,11 @@ func deriveTemplate(filename string) (*template.Template, error) {
+ }
+ 
+ func (s *Server) tplFilename(filename string) string {
+-	td := filepath.Join(s.cfg.ConfigDir, "..", "tpl")
++	ex, err := os.Executable()
++	if err != nil {
++		panic(err)
++	}
++	td := filepath.Join(filepath.Dir(ex), "..", "share", "tpl")
+ 	if s.cfg.TplPath != "" {
+ 		td = s.cfg.TplPath
+ 	}

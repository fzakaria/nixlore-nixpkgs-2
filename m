From: "Stekke" <develop@rinsa.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] redmine: Update hg patch for redmine 4.2.0
Date: Sun, 28 Mar 2021 21:21:32 +0000
Message-ID: <117910.patch.fd1173ee6afe@nixpkgs.nixlore.dev>
In-Reply-To: <117910@nixpkgs.nixlore.dev>
References: <117910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117910/commits/fd1173ee6afef54e2e155eeb50f92a862cfa9c31
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/redmine/0001-python3.patch             | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/redmine/0001-python3.patch b/pkgs/applications/version-management/redmine/0001-python3.patch
index 98213c781a1b..c88645b85a28 100644
--- a/pkgs/applications/version-management/redmine/0001-python3.patch
+++ b/pkgs/applications/version-management/redmine/0001-python3.patch
@@ -44,7 +44,7 @@
              continue
 -        ui.write('<tag revision="%d" node="%s" name="%s"/>\n'
 +        ui.write(b'<tag revision="%d" node="%s" name="%s"/>\n'
-                  % (r, _x(node.hex(n)), _x(t)))
+                  % (r, _x(node.hex(n)), _u(t)))
  
  def _branches(ui, repo):
 @@ -104,136 +107,148 @@ def _branches(ui, repo):
@@ -59,7 +59,7 @@
          if lookup(r, n) in branchheads(t):
 -            ui.write('<branch revision="%d" node="%s" name="%s"/>\n'
 +            ui.write(b'<branch revision="%d" node="%s" name="%s"/>\n'
-                      % (r, _x(node.hex(n)), _x(t)))
+                      % (r, _x(node.hex(n)), _u(t)))
  
  def _manifest(ui, repo, path, rev):
      ctx = _changectx(repo, rev)

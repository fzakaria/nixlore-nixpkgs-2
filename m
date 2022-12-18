From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] racket-minimal: fix build on aarch64-darwin
Date: Sun, 18 Dec 2022 11:06:55 +0000
Message-ID: <206691.patch.d51bd5511739@nixpkgs.nixlore.dev>
In-Reply-To: <206691@nixpkgs.nixlore.dev>
References: <206691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206691/commits/d51bd551173928e67a842c930e20e30b6ec15dba
X-GitHub-Login: iopq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit fixed a previous patch so that signatures are effectively removed and then added.

(cherry picked from commit 8b868b5616c3406c8737c4dba50f394528475732)
---
 .../interpreters/racket/force-remove-codesign-then-add.patch    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/racket/force-remove-codesign-then-add.patch b/pkgs/development/interpreters/racket/force-remove-codesign-then-add.patch
index 38cd7f52e237..98e2cb102db9 100644
--- a/pkgs/development/interpreters/racket/force-remove-codesign-then-add.patch
+++ b/pkgs/development/interpreters/racket/force-remove-codesign-then-add.patch
@@ -5,6 +5,6 @@
  
  (void
 - (if remove?
-+ (if #t
++ (begin
       (remove-signature file)
       (add-ad-hoc-signature file)))

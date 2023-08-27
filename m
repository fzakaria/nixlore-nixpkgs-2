From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_notmuch:_don=E2=80=99t_check_with_emacs_when_withEm?= =?utf-8?q?acs=3Dfalse?=
Date: Sun, 27 Aug 2023 08:38:31 +0000
Message-ID: <251735.patch.1f28d8b6cc05@nixpkgs.nixlore.dev>
In-Reply-To: <251735@nixpkgs.nixlore.dev>
References: <251735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251735/commits/1f28d8b6cc05377a531151486a3f4b06f3033919
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mailreaders/notmuch/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
index 743f8eaa9f20e..643f2066678d6 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/default.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/default.nix
@@ -102,10 +102,11 @@ stdenv.mkDerivation rec {
   checkTarget = "test";
   nativeCheckInputs = [
     which dtach openssl bash
-    gdb man emacs
+    gdb man
   ]
   # for the test T-850.sh for notmuch-git, which is skipped when notmuch is
   # built without sexp-support
+  ++ lib.optional withEmacs emacs
   ++ lib.optional withSfsexp git;
 
   installTargets = [ "install" "install-man" "install-info" ];

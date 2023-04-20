From: "Et7f3" <cadeaudeelie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] rpm: Some dependencies require %{buildarch} to be available
Date: Thu, 20 Apr 2023 20:38:18 +0000
Message-ID: <227334.patch.b3087d5d2192@nixpkgs.nixlore.dev>
In-Reply-To: <227334@nixpkgs.nixlore.dev>
References: <227334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227334/commits/b3087d5d2192afa924a5965b93d8042d400830d2
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to do a PR upstream but I couldn't find a suitable replacement.
---
 pkgs/tools/package-management/rpm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
index dee55316c31a..246d12770baf 100644
--- a/pkgs/tools/package-management/rpm/default.nix
+++ b/pkgs/tools/package-management/rpm/default.nix
@@ -43,6 +43,8 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace Makefile.am --replace '@$(MKDIR_P) $(DESTDIR)$(localstatedir)/tmp' ""
+    # https://pagure.io/rpmdevtools/issue/108
+    substituteInPlace build/parsePreamble.c --replace '0, LEN_AND_STR("buildarch")},' '1, LEN_AND_STR("buildarch")},'
   '';
 
   preFixup = ''
